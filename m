From: "Crdr0122" <Crdr0122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rstudio
Date: Thu, 01 Jan 2026 12:31:30 +0000
Message-ID: <475882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475882
X-GitHub-Login: Crdr0122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Try to build rstudio

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/85890n34sn1fkgsakqxrz15i10rcr64a-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/kjq80j40x7d8jh5r44q55gzybifs78kp-r-location.patch
patching file src/cpp/core/r_util/REnvironmentPosix.cpp
patching file src/node/desktop/src/main/detect-r.ts
Hunk #1 succeeded at 337 (offset 32 lines).
applying patch /nix/store/mjv419wdgq5pm39yflz4v5bmbszc5z9c-clang-location.patch
patching file src/cpp/core/libclang/LibClang.cpp
applying patch /nix/store/f0wcnm0madkja4v3fdwk7scs4l92vzkx-ignore-etc-os-release.patch
patching file cmake/globals.cmake
patching file cmake/modules/OsRelease.cmake
patching file package/linux/CMakeLists.txt
Hunk #2 succeeded at 47 (offset 5 lines).
applying patch /nix/store/z7q3f8r1iny0hjc5cw438292p1k0cn5w-dont-yarn-install.patch
patching file src/gwt/build.xml
Hunk #1 succeeded at 183 (offset 44 lines).
applying patch /nix/store/y95dgzn2mh76abgwwm5493366ll6w1ig-dont-npm-ci.patch
patching file src/node/desktop/CMakeLists.txt
patching file src/node/desktop/package.json
applying patch /nix/store/r6bb1232ric0zq7rjn963fvkzwh6jfr6-fix-darwin.patch
patching file cmake/globals.cmake
Hunk #1 succeeded at 321 (offset -13 lines).
patching file src/cpp/CMakeLists.txt
Hunk #1 succeeded at 168 (offset -75 lines).
Hunk #2 succeeded at 413 (offset -70 lines).
patching file src/node/CMakeNodeTools.txt
patching file src/node/desktop/CMakeLists.txt
Hunk #1 succeeded at 232 (offset -4 lines).
patching file src/node/desktop/src/main/session-launcher.ts
Hunk #1 succeeded at 85 (offset -6 lines).
Hunk #2 succeeded at 543 (offset -3 lines).
Executing npmConfigHook
/build/source/src/node/desktop /build/source
Configuring npm
Validating consistency between /build/source/src/node/desktop/package-lock.json and /nix/store/8j52ajmkp0j6wgnmakgh9g6j7dyj97p8-rstudio-2025.09.2+418-npm-deps/package-lo>
Fixing lockfile
Making cache writable
Setting npm_config_cache to /build/cache
Installing dependencies
npm warn Unknown env config "nodedir". This will stop working in the next major version of npm.
npm warn Unknown env config "platform". This will stop working in the next major version of npm.
npm warn Unknown env config "arch". This will stop working in the next major version of npm.
npm error code EUSAGE
npm error
npm error `npm ci` can only install packages when your package.json and package-lock.json or npm-shrinkwrap.json are in sync. Please update your lock file with `npm inst>
npm error
npm error Missing: encoding@ from lock file
npm error
npm error Clean install a project
npm error
npm error Usage:
npm error npm ci
npm error
npm error Options:
npm error [--install-strategy <hoisted|nested|shallow|linked>] [--legacy-bundling]
npm error [--global-style] [--omit <dev|optional|peer> [--omit <dev|optional|peer> ...]]
npm error [--include <prod|dev|optional|peer> [--include <prod|dev|optional|peer> ...]]
npm error [--strict-peer-deps] [--foreground-scripts] [--ignore-scripts] [--no-audit]
npm error [--no-bin-links] [--no-fund] [--dry-run]
npm error [-w|--workspace <workspace-name> [-w|--workspace <workspace-name> ...]]
npm error [--workspaces] [--include-workspace-root] [--install-links]
npm error
npm error aliases: clean-install, ic, install-clean, isntall-clean
npm error
npm error Run "npm help ci" for more info
npm error A complete log of this run can be found in: /build/cache/_logs/2026-01-01T12_24_02_996Z-debug-0.log

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.61, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source`

### Notify maintainers

@ciil
@TomaSajt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSU@ciil

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475882
