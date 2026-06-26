From: "sspeaks" <sspeaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mailspring: fix indefinite build hang during electron packaging
Date: Fri, 26 Jun 2026 22:42:07 +0000
Message-ID: <535845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535845
X-GitHub-Login: sspeaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`mailspring` hangs forever during its build (the Electron packaging step), both on Hydra and reproducibly locally. See #535781 and the [Hydra log](https://hydra.nixos.org/build/332813026/nixlog/8).

### Root cause

The build zips the already-unpacked `${electron.dist}` into `electron.zip` only so that `@electron/packager` (18.3.6) can unzip it again. Its `extract-zip` (2.0.1) dependency intermittently **deadlocks mid-extraction** on newer Node: the write stream for an entry never fires its completion event, so extraction `await`s a promise that never resolves. The process goes completely idle (all libuv workers parked in `futex_do_wait`, main thread in `epoll_wait`, ~0 syscalls) while the `---> Packaging for Ns` timer ticks on forever.

I confirmed this by reproducing the exact Hydra derivation locally and stracing the hung `node app/build/build.js`: it had FDs open on `electron.zip` (read) and a half-written `libvk_swiftshader.so` (write), with no pending I/O. Because the failure depends on stream timing, it passed `nixpkgs-review` but hangs on Hydra.

### Fix

Skip the zip round-trip entirely: hand `@electron/packager` the unpacked Electron dist and replace its extract step with a recursive copy (`fs.cpSync`), avoiding `extract-zip`. Also drops the now-unused `zip` `nativeBuildInput`.

Verified with a local `nix build .#mailspring`: the build now completes instead of hanging, producing a working `bin/mailspring` that wraps `electron-41.7.2` with the assembled `app.asar`.

Fixes #535781

cc @wrench-exile-legacy

## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality: built and confirmed the indefinite hang is resolved; `result/bin/mailspring` is produced and references electron + the `app.asar`.
- [x] Ran `nixpkgs-review`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md) and other READMEs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535845
base-commit: 05d5cf8425f3622c0c28c00a61232d4501508791
