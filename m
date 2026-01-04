From: "blltrx" <blltrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sharkey
Date: Sun, 04 Jan 2026 18:12:10 +0000
Message-ID: <476917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476917
X-GitHub-Login: blltrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

added the following to my configuration on unstable:
```nix
services.sharkey = {
  enable = true;
  settings.url = "example.com";
  package = pkgs-unstable.sharkey;
};
```
This build failure also happened when using unstable for all packages and options, but I have since moved to stable by default in part to avoid this error, hence the `pkgs-unstable` prefix.


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/317944547

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ahvg92hb6kdbjxv6pj12zzhlk8dqbqnr-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing pnpmConfigHook
Found 'pnpm' with version '9.15.9'
Using fetcherVersion: 2
Configuring pnpm store
/build /build/source
/build/source
Installing dependencies
[41m[30m ERR_PNPM_UNSUPPORTED_ENGINE [39m[49m [31mUnsupported environment (bad pnpm and/or Node.js version)[39m

Your Node version is incompatible with "/build/source/packages/backend".

Expected version: ^22.0.0
Got: v24.12.0

This is happening because the package's manifest has an engines.node field specified.
To fix this issue, install the required Node version.

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to "" (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the 'got: sha256-' value back into the pnpmDeps.hash field
```

### Additional context

I tried to (using a local copy of the nixpkgs repo) pin the nodejs version to nodejs_22 [as seen here](https://github.com/NixOS/nixpkgs/commit/268441e431da469252e086320108a75c283957b9), but this did not change the output. I'm not familiar with the source code, or nodejs/pnpm and so could not figure out a next step in troubleshooting.

### System metadata

fetching path input 'path:/nix/store/65lvd2sgh752p580mk6016wdkk3w828j-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20260103.30a3c51`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/blltrx/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/blltrx/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/blltrx/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/blltrx/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zp4ccr3fvndjx0dznjg7yf49xh68bdzw-lix-2.93.3/share`
 - channels(root): `"home-manager, nixos, nixos-unstable, nixpkgs"`
 - nixpkgs: `/nix/store/65lvd2sgh752p580mk6016wdkk3w828j-source`

### Notify maintainers

@hesiod 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476917
