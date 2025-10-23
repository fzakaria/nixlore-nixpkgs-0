From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC: declarative `add_header` management for nginx
Date: Thu, 23 Oct 2025 14:10:00 +0000
Message-ID: <454918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454918
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# RFC: declarative `add_header` management for nginx

This issue is a request for comment on a piece of work that I am proposing to do myself. I would like to check whether the direction is sound, and whether this change would be welcome in nixpkgs. I will make some form of this work for my own configuration; however, I would like this opportunity to contribute to nixpkgs, and I gain from this as well by ensuring that this work will be maintained and kept in sync with the rest of the nginx service.

@fpletz @RaitoBezarius @dasJ @Conni2461 @helsinki-Jo @ulrikstrid > I ping you as maintainers of the nginx package. I hope it is welcome and apologise if it is not

## Motivation

The nginx `add_header` directive has non-intuitive inheritance behaviour. Consider this common scenario:
```nginx
server {
  add_header X-Global "global";
  root = "/var/www";
  
  location /api {
    add_header X-Local "local";
    # X-Global is dropped here, but is it intentional?
  }
}
```
**Problem:** When you use `add_header` in a child context (location), **ALL** parent headers are silently dropped. This is:
- Confusing and counter-intuitive
- Requires manual duplication or include files
- Makes intent unclear (accidental drop vs. intentional)
- This behavior is [documented in nginx](https://nginx.org/en/docs/http/ngx_http_headers_module.html#add_header) but catches even experienced users by surprise

**Current solution**: In nixpkgs, we rely on `gixy` to catch these problematic situations and reject them, leaving the user to rewrite the configuration in a way that satisfies both them and `gixy`. My guess is that, most of the time, in this situation, users end up dropping the global header to satisfy `gixy`, even though this may not achieve their desired behaviour. In my personal case, I had set up nginx with the [Hardened setup with TLS and HSTS preloading](https://nixos.wiki/wiki/Nginx#Hardened_setup_with_TLS_and_HSTS_preloading) of the NixOS wiki, but had been dropping the headers clashing with other services.

**Proposed solution:** I am proposing to implement a declarative, type-safe Nix API that:
- Gives structure to the `add_header` declarations
- Supports intentional drops of headers
- Detects accidental header drops at eval time
- Generates clean nginx config
- Works correctly with gixy
- Proposes an opt-in, explicit, and controllable inheritance mechanism

## Core design

### Type system
```nix
let
  headerValueType = with types; either str (submodule {
    options = {
      value = mkOption {
        type = str;
        description = "Header value.";
      };
      always = mkOption {
        type = bool;
        default = false;
        description = "Add header for all response codes (including errors).";
      };
    };
  });
in

# Available at:
# - services.nginx.addHeaders
# - services.nginx.virtualHosts.<n>.addHeaders
# - services.nginx.virtualHosts.<n>.locations.<n>.addHeaders
addHeaders = mkOption {
  type = with types; attrsOf (nullOr (either headerValueType (listOf headerValueType)));
  default = {};
  description = "Response headers to add at this level.";
};

# Available at:
# - services.nginx.virtualHosts.<n>.inheritAddHeaders
# - services.nginx.virtualHosts.<n>.locations.<n>.inheritAddHeaders
inheritAddHeaders = mkOption {
  type = types.bool;
  default = false;
  description = ''
    Whether to inherit addHeaders from parent context.
    When false (default), uses nginx's native behavior (child headers replace parent headers).
    When true, child headers are merged with parent headers.
  '';
};
```
### Example usage
```nix
virtualHosts."example.com" = {
  # Syntactic sugar: string auto-promoted
  addHeaders."X-Global" = "global";
  addHeaders."X-Global-2" = "global-2";
  root = "/var/www";
  
  locations."/global-and-local" = {
    # Inherits X-Global and X-Global-2 from parent
    inheritAddHeaders = true;
    addHeaders."X-Local" = "local";
  };
  
  locations."/only-local" = {
    # Does NOT inherit (the default, nginx's native behavior). We detect if 
    # headers would be dropped and reject the configuration if there are any,
    # unless the user's intent is clear via null.
    inheritAddHeaders = false;
    addHeaders."X-Global" = null;    # Required - marks intent clearly
    addHeaders."X-Global-2" = null;  # Required - without these, config is rejected
    addHeaders."X-Local" = "local";
  };
  
  locations."/local-with-override" = {
    # Inherits but explicitly drops X-Global
    inheritAddHeaders = true;
    addHeaders."X-Global" = null;  # Intentional drop even with inheritance
    # X-Global-2 still inherited
    addHeaders."X-Local" = "local";
  };
};
```
**Generates:**
```nginx
server {
  add_header X-Global "global";
  add_header X-Global-2 "global-2";
  root /var/www;
  
  location /global-and-local {
    add_header X-Global "global";
    add_header X-Global-2 "global-2";
    add_header X-Local "local";
  }
  
  location /only-local {
    add_header X-Local "local";
    # X-Global and X-Global-2 intentionally omitted
  }
  
  location /local-with-override {
    add_header X-Global-2 "global-2";
    add_header X-Local "local";
    # X-Global intentionally omitted via null
  }
}
```
**Note:** This configuration would be rejected by `gixy` because of the dropped headers in `/only-local`, but we know better because the user has made their intent clear with explicit `null` values.

## Inheritance mechanism

### The `inheritAddHeaders` flag

Available at:
- `virtualHosts.<n>.inheritAddHeaders` - Per-virtualHost (inherits from http level)
- `virtualHosts.<n>.locations.<n>.inheritAddHeaders` - Per-location (inherits from virtualHost level)

**Behaviour:**

- **When `false` (default)**: Child gets only its own headers (nginx's native behavior)
- **When `true`**: Child inherits all parent headers, merged with its own

**Default is `false`** to match nginx's native behavior and avoid surprises. Users opt-in to the safer inheritance behavior.

### Inheritance algorithm
```nix
finalHeaders = 
  if context.inheritAddHeaders then
    # Merge parent headers, child overrides/nulls win
    parentHeaders // contextHeaders
  else
    # Only child headers (nginx native behavior)
    contextHeaders;
    
# Filter out null values (intentional drops)
generatedHeaders = lib.filterAttrs (n: v: v != null) finalHeaders;
```
### Safety: dropped header detection

When `inheritAddHeaders = false`, check for accidentally dropped headers:
```nix
droppedHeaders = 
  lib.attrNames (
    lib.filterAttrs 
      (name: _: 
        !(childHeaders ? ${name}) &&      # Not in child AND
        (parentHeaders.${name} != null)   # Parent has non-null value
      ) 
      parentHeaders
  );

# Error if headers dropped without null marking
if (childHeaders != {}) && (droppedHeaders != []) then
  throw ''
    Context "${path}" will drop parent headers: ${toString droppedHeaders}
    
    To fix this, either:
    1. Set inheritAddHeaders = true to inherit parent headers
    2. Explicitly set dropped headers to null: addHeaders."X-Global" = null;
    3. Manually add parent headers to this context
  '';
```
**Note:** We implement this detection ourselves because we globally disable gixy's `add_header_redefinition` check. Since gixy doesn't support per-location warning suppression, we must disable it globally. While implementing safety checks at the Nix level is more convenient for users (better error messages, earlier detection), the primary reason is the lack of local suppression in gixy. We do not plan to contribute per-location suppression to gixy, as our Nix-level solution works well for our needs.

## Syntactic sugar

To make the API ergonomic, auto-promote simpler types:
```nix
# String → {value = "string"; always = false;}
addHeaders."X-Frame" = "SAMEORIGIN";

# List of strings → [{value = "str1"; always = false;} {value = "str2"; always = false;}]
addHeaders."Link" = ["<https://a.com>; rel=preload" "<https://b.com>; rel=preload"];

# List with mixed types and different always settings
addHeaders."X-Test" = [
  "success-only"  # Auto-promoted with always = false
  { value = "all-responses"; always = true; }
];
```
**Implementation:** Use `types.either` coercion in the type definition to auto-promote strings and lists. Strings promote with `always = false` by default to match nginx's native behavior (only on success codes).

## gixy integration

### Always skip `add_header_redefinition`

Since we handle inheritance in Nix, gixy's check becomes a false positive. Always invoke:
```nix
gixy --skips add_header_redefinition ${configFile}
```
**Why:** gixy doesn't support per-location warning suppression, only a global `--skips` flag. Since we cannot disable the check locally where our intentional drops occur, we must disable it globally and reimplement the safety check at the Nix level. Our Nix-level implementation also provides better error messages and earlier detection, which is convenient.

## Implementation plan

I imagine each phase to come with a pull request deliverable

### Phase 1: Introduce the new API

**Tasks:**
1. Add `addHeaders` option type with syntactic sugar (auto-promotion to lists of attrsets value/always).
1. Implement conversion from Nix API to valid nginx configuration, with proper escaping support.
1. Add detection of clashes between the Nix API and `extraConfig`.
1. Prepare the framework for testing, comparing a configuration written with the Nix API and one written by hand.
1. Document the new API; update existing documentation to recommend this by default rather than `extraConfig`.

At this point, we can start using the new API, playing with it, maybe migrating parts of nixpkgs to it, and gathering user feedback.

### Phase 2: Implement the detection of dropped headers

**Tasks:**
1. Implement the detection of dropped headers at eval time with clear error messages.
1. Test the detection of dropped headers.

At this point, `gixy`'s `add_header_redefinition` check still has our backs, but we should never reach a point where it is useful. This deserves a PR in itself as this will be the cornerstone of the safety of the new API once we drop the check.

### Phase 3: Allow explicitly dropping headers

**Tasks:**
1. Extend the API to support `null` as a value for `addHeaders.<h>`.
1. Extend the detection of dropped headers to accept headers dropped explicitly via `null`.
1. Update gixy invocation to skip `add_header_redefinition`.
1. Test and document.

This is the first phase that actually brings something that wasn't possible before.

### Phase 4: Add a inheritance mechanism

**Tasks:**
1. Add `inheritAddHeaders` flag at virtualHost and location levels.
1. Implement inheritance of headers and explicit drop via `null`
1. Test and document.

Phases 3 and 4 are actually somewhat independent, in the sense that we could very well already implement a simple inheritance mechanism, allowing only to _add_ new headers before implementing phase 3. However, although I would find the inheritance mechanism pleasant to have, the core contribution of this proposal really is the possibility to explicitly drop headers. Indeed, if the inheritance mechanism is a nice-to-have avoiding duplication but easy to work around, the explicit drop of headers is something that is currently difficult to do properly in nixpkgs.

---

Here we are. Thanks for reading! Hopefully, I did not bore you to death, and you are at least somewhat excited by this proposal. Any comments are welcome, whether on the proposed solution, implementation plan, or anything, really. I have some time to dedicate to this, but my time is not infinite, and I cannot promise any timeline. I would however hope to get this done “quickly”, as in before the end of the calendar year?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454918
