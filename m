From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rstudio
Date: Fri, 24 Apr 2026 22:12:28 +0000
Message-ID: <471064.c4316713589@nixpkgs.nixlore.dev>
In-Reply-To: <471064@nixpkgs.nixlore.dev>
References: <471064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471064#issuecomment-4316713589
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure reported by OP has long been fixed, but recently a new build failure happens:

```
Running phase: unpackPhase
unpacking source archive /nix/store/dhgxmksbc6f2mpikihfw25phv9a1blbx-source
source root is source
Running phase: patchPhase
applying patch /nix/store/9j48g4y9jixd4zqsxsashfsm3842vnky-r-location.patch
patching file src/cpp/core/r_util/REnvironmentPosix.cpp
patching file src/node/desktop/src/main/detect-r.ts
Hunk #1 succeeded at 337 (offset 32 lines).
applying patch /nix/store/jwp4n9izmia8aw9d0jwq1ddgq2bdcy67-clang-location.patch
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
applying patch /nix/store/z5v0m1b7l77962v1gg2qkmid607y38fw-fix-darwin.patch
patching file cmake/globals.cmake
Hunk #1 succeeded at 335 (offset -5 lines).
Hunk #2 succeeded at 466 (offset -5 lines).
patching file src/cpp/CMakeLists.txt
patching file src/cpp/session/postback/CMakeLists.txt
patching file src/node/CMakeNodeTools.txt
patching file src/node/desktop/CMakeLists.txt
Hunk #1 succeeded at 232 (offset -4 lines).
patching file src/node/desktop/src/main/session-launcher.ts
Executing npmConfigHook
/build/source/src/node/desktop /build/source
Configuring npm
Validating consistency between /build/source/src/node/desktop/package-lock.json and /nix/store/s5s7xn2w4fy1r20z2b3a333g115cjy48-rstudio-2026.01.1+403-npm-deps/package-lock.json
Fixing lockfile
Making cache writable
Setting npm_config_cache to /build/cache
Installing dependencies
/nix/store/x9iv5gxv2knxzx7p8gh0l139hd4d73cl-npm-config-hook/nix-support/setup-hook: line 125: npm: command not found

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `npmDepsFetcherVersion = 2` (and update `npmDepsHash`)
2. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
3. Set `npmFlags = [ "--legacy-peer-deps" ]`
```
