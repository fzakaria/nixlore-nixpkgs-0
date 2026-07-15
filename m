From: "otomir23" <otomir23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yarn-berry_4: invalid hard-coded error message "Tried to use yarn-berry_4.yarnConfigHook (nixpkgs) which expects lockfile version 8, but found lockfile version 8"
Date: Wed, 15 Jul 2026 20:20:10 +0000
Message-ID: <542343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542343
X-GitHub-Login: otomir23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When trying to use `yarn-berry_4.yarnConfigHook` with a `yarn.lock` version 8, I got the following confusing error message:
```
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set enableGlobalCache to false
➤ YN0001: Error: Tried to use yarn-berry_4.yarnConfigHook (nixpkgs) which expects lockfile version 8, but found lockfile version 8
    at /nix/store/s7gp502gvh89kqq2vgzls7043x25g6gd-yarn-berry-offline-4.14.1/bin/yarn:461:17068
    at Ot.start (/nix/store/s7gp502gvh89kqq2vgzls7043x25g6gd-yarn-berry-offline-4.14.1/bin/yarn:175:2001)
    at pC.execute (/nix/store/s7gp502gvh89kqq2vgzls7043x25g6gd-yarn-berry-offline-4.14.1/bin/yarn:461:16892)
    at async pC.validateAndExecute (/nix/store/s7gp502gvh89kqq2vgzls7043x25g6gd-yarn-berry-offline-4.14.1/bin/yarn:94:787)
    at async e.run (/nix/store/s7gp502gvh89kqq2vgzls7043x25g6gd-yarn-berry-offline-4.14.1/bin/yarn:98:3263)
    at async HSt (/nix/store/s7gp502gvh89kqq2vgzls7043x25g6gd-yarn-berry-offline-4.14.1/bin/yarn:749:8138)
    at async QT (/nix/store/s7gp502gvh89kqq2vgzls7043x25g6gd-yarn-berry-offline-4.14.1/bin/yarn:750:142)
```

Turns out after `yarn-berry_4` was updated to [`v4.14.0`](https://github.com/yarnpkg/berry/commit/487d1e62824d37624857002a753f4a27d9e90b7d#diff-51e4f558fae534656963876761c95b83b6ef5da5103c4adef6768219ed76c2de) it is actually expected for `yarn.lock` version to be 9, but since the error message is [hard-coded](https://github.com/NixOS/nixpkgs/blob/873f710a2bcfd68c8a15b2f056d7716a34dbf9a7/pkgs/by-name/ya/yarn-berry/fetcher/berry-4-offline.patch#L9) it displays the wrong expected version.

### Steps to reproduce

- Create a yarn package using any version with lockfile v8 (it was `4.10.3` in my case)
- Create the following derivation:
```nix
{ stdenv, yarn-berry_4, nodejs }: let
  yarn = yarn-berry_4;
in stdenv.mkDerivation (finalAttrs: {
  pname = "repro";
  version = "0.0.0";
  src = ./.;
  offlineCache = yarn.fetchYarnBerryDeps {
    inherit (finalAttrs) src;
    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
  };
  nativeBuildInputs = [
    yarn.yarnBerryConfigHook
    nodejs
  ];
})
```
- Evaluate the derivation with `nixpkgs` version that has `yarn-berry_4` version `4.14.0` or later

### Expected behaviour

Error message shows the correct expected lockfile version (either by updating the hard-coded error message every time yarn update their lockfile version, or by changing the patch to dynamically get the expected version from somewhere)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260708.0bb7ec5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/damir/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/damir/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/damir/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/damir/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/fvaij8qcyf6pg30yhbl6fhcvd4kid57r-lix-2.95.2/share`
 - nixpkgs: `/nix/store/gdsajkamj68va7gl12sdqj4q562jg6rm-source`
```

### Notify maintainers

@ryota-ka @pyrox0 @DimitarNestorov

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542343
