From: "voidcontext" <voidcontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mise: mise install fails on darwin
Date: Wed, 23 Jul 2025 13:46:42 +0000
Message-ID: <427748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427748
X-GitHub-Login: voidcontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

On `x86_64-darwin` when trying to run `mise install just` it fails because of all the HTTP requests it makes returns with 400 Bad Request. I tried stable (Version: 2025.5.3) and Unstable (Version: 2025.7.14), the result is the same. On `x86_64-linux` it seems to be fine.

### Steps to reproduce

Run `mise install just` on `x86_64-darwin`.

### Expected behaviour

The just tool is installed without errors.

### Screenshots

_No response_

### Relevant log output

```console
❯ mise install just --verbose
DEBUG ARGS: mise install just --verbose
DEBUG install_some_versions: just@latest
DEBUG GET http://mise-versions.jdx.dev/just
DEBUG starting new connection: http://mise-versions.jdx.dev/
DEBUG GET http://mise-versions.jdx.dev/just 400 Bad Request
DEBUG GET https://mise-versions.jdx.dev/just
DEBUG starting new connection: https://mise-versions.jdx.dev/
DEBUG GET https://mise-versions.jdx.dev/just 400 Bad Request
DEBUG Error getting versions from versions host: HTTP status client error (400 Bad Request) for url (https://mise-versions.jdx.dev/just)
DEBUG GET Downloading https://mise-versions.jdx.dev/aqua-registry/casey/just/registry.yaml to ~/Library/Caches/mise/aqua-registry/pkgs/casey/just/registry.yaml
DEBUG GET https://mise-versions.jdx.dev/aqua-registry/casey/just/registry.yaml
DEBUG starting new connection: https://mise-versions.jdx.dev/
DEBUG GET https://mise-versions.jdx.dev/aqua-registry/casey/just/registry.yaml 400 Bad Request
Error: 
   0: HTTP status client error (400 Bad Request) for url (https://mise-versions.jdx.dev/aqua-registry/casey/just/registry.yaml)

Location:
   src/http.rs:78

Version:
   2025.7.17 macos-x64 (1980-01-01)

Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
Run with RUST_BACKTRACE=full to include source snippets.
```

### Additional context

_No response_

### System metadata

```
- system: `"x86_64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-darwin
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/gaborpihaj/.config/nix/nix.conf:/Users/gaborpihaj/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gaborpihaj/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/scl09khapvbraj0zfm6jir9s1lam8f23-lix-2.91.3/share`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/gaborpihaj/.config/nix/inputs/nixpkgs`
 - ```

### Notify maintainers

@konradmalik 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/427748
