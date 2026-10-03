From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Sat, 03 Oct 2026 01:29:42 +0000
Message-ID: <566223.c5964118765@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5964118765
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ferris-qq the driver check is fixed at 4c9a3f13. stdenv sets nullglob, so `ls` was listing the build directory and exiting 0. It now counts the glob:

```sh
if ! { set -- "$out"/lib/*.so."$version"; [ $# -gt 0 ]; }; then
```

`production` with `version = "999.0.0"` fails with the message now, and production itself still builds. Thanks for the preInstallCheck probe, that pinned it exactly.

The NV_VERSION_STRING and `meta.mainProgram` sentences are out of the commit message; they described ba1087c, which no longer matches this commit, as you said.

libXNVCtrl is covered now. Its output has nothing to check a version against: no version string in the library, `libXNVCtrl.so.0` SONAME, nothing in the headers, and no generated version.h. So it checks its source. A `checkPhase` compares `NVIDIA_VERSION` in `src/version.mk` with the version it is built as, and with production's arguments, beta's `settingsSha256` and beta's source already in the store, it fails with

```
the source is not nvidia-settings 595.104.02:
NVIDIA_VERSION = 595.45.04
```

while 340.108, 390.157 and 595.104.02 build with it. libnvidia-container's copy stays out of scope, it is not under `linuxPackages.nvidiaPackages`.

On the versioned `name`: we keep the checks. A version check is what nixpkgs asks for here. The stdenv chapter recommends `versionCheckHook` when a package has no tests of its own, `testers.testVersion` lists an old hash in a fixed-output derivation as one of its reasons to exist, and about 2000 packages use `versionCheckHook`. Naming the source after its version inside a package is rare: of roughly 15000 packages that use `fetchFromGitHub`, about 140 pass a `name` at all, and the ones I read use it to describe the tarball. nixpkgs does have the mechanism for what you described, `fetchedSourceNameDefault`, but it is an evaluator setting that defaults to `"source"` and switching it renames every `fetch*` source in that evaluation, so it fits a developer's own config rather than this PR.

AI disclosure: this comment was written with assistance from omp (DeepSeek V4.1 Flash).
