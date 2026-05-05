From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mise
Date: Tue, 05 May 2026 15:03:35 +0000
Message-ID: <516902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516902
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Update `mise` from `2026.4.20` to `2026.4.28`.
2. Build the package:
```console
nix-build --option sandbox true --arg config "{ allowUnfree = true; allowAliases = false; }" --arg overlays "[ ]" -A mise
```
3. Observe failure during `checkPhase`.

See https://nixpkgs-update-logs.nix-community.org/mise/2026-05-03.log

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
failures:

---- git::tests::clone_by_sha_does_not_panic stdout ----

thread 'git::tests::clone_by_sha_does_not_panic' panicked at src/git.rs:498:14:
gix clone with SHA must not panic and must succeed: Failed to invoke program "git-upload-pack"

Caused by:
    No such file or directory (os error 2)

Location:
    src/git.rs:169:45
```
### Additional context

Upstream added `git::tests::clone_by_sha_does_not_panic` in `jdx/mise#9473`. The test uses a local `file://` clone so it can run offline. gix local/file transport spawns `git-upload-pack` by name, but `git` is not currently in `nativeCheckInputs`.

The package already patches direct `git` calls:
```nix
substituteInPlace ./src/git.rs \
  --replace-fail '"git"' '"${lib.getExe git}"'
```
That does not cover gix's internal `git-upload-pack` lookup.

Proposed fix:
```diff
   nativeCheckInputs = [
     cacert
     cmake
+    git
     rustPlatform.bindgenHook
   ];
```
This makes the test dependency explicit. I do not think this needs a runtime wrapper: the reported nixpkgs failure is in `checkPhase`, and the original upstream runtime bug is for HTTPS remote tasks, whose gix transport does not spawn local `git-upload-pack`.

Relevant upstream links:

- `jdx/mise#9472`: original SHA-ref panic discussion
- `jdx/mise#9473`: merged fix adding the failing test
- `jdx/mise#9478`: `2026.4.28` release PR

### System metadata

nix-shell -p nix-info --run "nix-info -m"
these 13 paths will be fetched (1.24 MiB download, 13.42 MiB unpacked):
  /nix/store/ksbbp7hparv3l9jy4pwgb8vy0gziqwfb-DarwinTools-1
  /nix/store/4rqfrsyqp53wavnk86k4flm35vhagwjk-bzip2-1.0.8-bin
  /nix/store/hrkhhbx6v8fzwnizwvqh9h0yff5vcp75-diffutils-3.12
  /nix/store/04z936yhx1bf003gba7z3q3cjv864sm7-ed-1.22.5
  /nix/store/5n5ynvylwkjrblm2lpj3ns2qc821fvmi-file-5.45
  /nix/store/wr33c2hmpj37sly95dzmy8b5jzpdm5gq-gnu-config-2024-01-01
  /nix/store/k5q5hl5zhvvh9j2q9nr6wk8wx4f5rddv-gnutar-1.35
  /nix/store/r0di2qx1f6g3g2b4894ql8vyqd5h6q9h-locale-118
  /nix/store/f6maq2cyq1jvda0fqn9gxh3lrdcz6w65-nix-info
  /nix/store/jqcdmxsh8zk7bn1qcxwq3dwjjx4p7i0f-patch-2.8
  /nix/store/4c9ajc7qmxd8kaanj1c9v0fbi60bn805-stdenv-darwin
  /nix/store/avjzyij6c5vbva2pqvfp7y9ch4aii05g-update-autotools-gnu-config-scripts-hook
  /nix/store/fc6w1zkl1klj979isgaag8a66jmpq1qs-xz-5.8.2-bin
copying path '/nix/store/ksbbp7hparv3l9jy4pwgb8vy0gziqwfb-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/4rqfrsyqp53wavnk86k4flm35vhagwjk-bzip2-1.0.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/5n5ynvylwkjrblm2lpj3ns2qc821fvmi-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/fc6w1zkl1klj979isgaag8a66jmpq1qs-xz-5.8.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/hrkhhbx6v8fzwnizwvqh9h0yff5vcp75-diffutils-3.12' from 'https://cache.nixos.org'...
copying path '/nix/store/wr33c2hmpj37sly95dzmy8b5jzpdm5gq-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/04z936yhx1bf003gba7z3q3cjv864sm7-ed-1.22.5' from 'https://cache.nixos.org'...
copying path '/nix/store/r0di2qx1f6g3g2b4894ql8vyqd5h6q9h-locale-118' from 'https://cache.nixos.org'...
copying path '/nix/store/k5q5hl5zhvvh9j2q9nr6wk8wx4f5rddv-gnutar-1.35' from 'https://cache.nixos.org'...
copying path '/nix/store/avjzyij6c5vbva2pqvfp7y9ch4aii05g-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/f6maq2cyq1jvda0fqn9gxh3lrdcz6w65-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/jqcdmxsh8zk7bn1qcxwq3dwjjx4p7i0f-patch-2.8' from 'https://cache.nixos.org'...
copying path '/nix/store/4c9ajc7qmxd8kaanj1c9v0fbi60bn805-stdenv-darwin' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/<user-name>/.config/nix/nix.conf:/Users/<user-name>/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/7wq8ha25l3l2rikjavcrvpv5la64fcf9-lix-2.95.2/share`
 - channels(root): `"darwin, home-manager, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers

@konradmalik

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516902
