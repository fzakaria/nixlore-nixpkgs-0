From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yarnConfigHook: Couldn't find the binary git
Date: Sat, 24 Jan 2026 23:44:50 +0000
Message-ID: <483500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483500
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When `yarn.lock` contains a package that resolves to a commit on GitHub, the output of `fetchYarnDeps` cannot be used by `yarnConfigHook` due to the error "Couldn't find the binary git".

### Steps to reproduce

Try to use an offline yarn cache that includes this `yarn.lock` cache entry:
```nix
# default.nix
let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  name = "yarn-test";
  src = ./.;
  nativeBuildInputs = [ pkgs.yarnConfigHook ];
  yarnOfflineCache = pkgs.fetchYarnDeps {
    yarnLock = ./yarn.lock;
    hash = "sha256-3HQOi6ADu1KxvYJVZNQUHnRXer3PypOzF0j3s9BqIpE=";
  };
}
```
```shell
nix run nixpkgs#yarn add @electron/rebuild@3.7.0
```
The following might need a hash update:
```sh
nix-build
```
So run it again after fixing the hash if needed.

### Expected behaviour

The configure phase should finish successfully.

### Screenshots

_No response_

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/n1n68n65ljha5rzk4qb5x3lbjq015py1-yarn
source root is yarn
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Executing yarnConfigHook
Validating consistency between /build/yarn/yarn.lock and /nix/store/26w2ahhlhgm72hc2684a9mxa8zi34plv-offline/yarn.lock
yarn config v1.22.22
warning package.json: No license field
success Set "yarn-offline-mirror" to "/nix/store/26w2ahhlhgm72hc2684a9mxa8zi34plv-offline".
Done in 0.02s.
yarn install v1.22.22
warning package.json: No license field
warning No license field
[1/4] Resolving packages...
error Couldn't find the binary git
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
```
### Additional context

- https://github.com/NixOS/nixpkgs/pull/444217
- Interestingly, the following upstream commit fixes this issue: https://github.com/unageek/graphest/commit/2bcb478acd40a1174606e51f4affeca56446c9f6

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.119, NixOS, 25.11 (Xantusia), 25.11.20251213.28bb483`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ulysses/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ulysses/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/ulysses/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ulysses/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ulysses/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w7x0993gjpy31k5v5xklnqmd8q0br8h0-lix-2.93.3/share`
 - nixpkgs: `/nix/store/iw28mqm7gwayj2apv2jqdi95mpsrrjzx-source`

### Notify maintainers

Not sure who to ping but @doronbehar @yuyuyureka

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483500
