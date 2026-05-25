From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gradle: allow nixpkgs derivations to substitute maven deps at build time
Date: Mon, 25 May 2026 07:56:22 +0000
Message-ID: <523913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523913
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #521882

This implementation is largely based on @mio-19's [work](https://github.com/mio-19/repo/blob/3eaa2f92541d951e2f6b875503c85a746163bbf1/libs/mitm-cache-fetch/package.nix). I tried something else before making this PR, but her implementation is way properer than what I started with.

> The `overrides` design came from gradle2nix v2 by @tadfisher : [tadfisher/gradle2nix#62](https://github.com/tadfisher/gradle2nix/pull/62)

## Changes

### Override hook in `mitm-cache/fetch.nix`

`mitm-cache.fetch` now accepts an `overrides` attrset keyed by "groupId:artifactId:version":
```nix
overrides = {
  "commons-logging:commons-logging:1.2" = {
    "commons-logging-1.2.jar" = originalDrv: replacementPath;
    "commons-logging-1.2.pom" = originalDrv: replacementPomDrv;
  };
};
```
When building the symlink tree, `mavenUrlToGav` parses each URL against a list of known Maven repository prefixes to extract the GAV. If an entry exists in `overrides` for that GAV + filename, the override function is called with the original fetchurl derivation and its return value becomes the symlink target. If the override ignores its argument (as `_: something` always does), the original `fetchurl` is never added to the derivation's input closure. It is never downloaded.

Only `hash`-type entries (downloaded files) are intercepted. `text` entries (synthesized maven-metadata XML) and redirect entries (shell-variable symlinks) are left unchanged.

### `local-deps.nix`'s two helper functions

`mkGradleLocalOverrides` - takes a list of artifact specs and returns an overrides attrset:
```nix
gradle.mkGradleLocalOverrides [
  {
    drv = pkgs.commons-logging; # nixpkgs derivation
    groupId = "commons-logging";
    artifactId = "commons-logging";
    version = "1.2"; # version Gradle requests
    jarPath = "share/java/commons-logging-1.3.6.jar";
  }
]
```
Generates a minimal four-field POM bearing the requested version coordinate (so Gradle's resolver doesn't notice the substitution), and points the `.jar` symlink to the nixpkgs store path.

`mkVersionChainUpgrade` - maps a list of old versions to a single replacement jar, designed for security patch chains:
```nix
gradle.mkVersionChainUpgrade {
  groupId = "commons-codec"; artifactId = "commons-codec";
  oldVersions = [ "1.0" "1.1" "1.2" ... "1.12" ];
  newVersion = "1.13";  # informational
  jar = fetchurl { url = "..."; hash = "sha256-..."; };
}
```
Each old version gets its own `.jar` and `.pom` symlink pointing to the replacement content.

### `security-overrides.nix` for CVE baseline

Built from `mkVersionChainUpgrade` calls, merged into every `gradle.fetchDeps` invocation automatically (lowest priority in the merge order). Currently empty pending hash verification, but the structure is complete. Three candidates are promising: `commons-codec < 1.13` (WS-2019-0379), `gson < 2.8.9` (CVE-2022-25647), `slf4j-api 1.x < 1.7.36`.

Merge order in `fetch-deps.nix` is
```
security-overrides  <  localDeps  <  caller overrides (highest wins)
```
## How to use it

**As a package author replacing a Maven dep with a nixpkgs package**:
```nix
mitmCache = gradle.fetchDeps {
  inherit (finalAttrs) pname;
  data = ./deps.json;
  localDeps = [
    {
      drv = pkgs.commons-logging;
      groupId = "commons-logging";
      artifactId = "commons-logging";
      version = "1.2"; # must match what's in deps.json
      jarPath = "share/java/commons-logging-1.3.6.jar";
    }
  ];
};
```
No other changes should be needed. The `deps.json` stays identical; the substitution only happens at build time when the MITM proxy serves the cache.

**As a security maintainer adding a CVE upgrade chain**:

Add one `mkVersionChainUpgrade` call to `security-overrides.nix` with a pinned `fetchurl` hash. It applies to all packages automatically on next rebuild.

**As an advanced user needing full control**:

Pass a raw `overrides` attrset (built manually or with the helpers).
It (should) win over everything else.

## Issues

- Mio's implementation scans `./lib/*.mavenProvides` automatically, this one doesn't. Users have to specify coords explicitly.
- Commits have been heavily written using AI. I understand it, but just letting you know. The `Assisted-by:` footer is set.
- (probably more that I didn't think about)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523913
base-commit: 0e2dde18830097658f3ca17be8bc44da96460bc5
