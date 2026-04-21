From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidtime-desktop: 0.0.42 -> 0.1.0
Date: Tue, 21 Apr 2026 07:56:13 +0000
Message-ID: <505399.c4286847656@nixpkgs.nixlore.dev>
In-Reply-To: <505399@nixpkgs.nixlore.dev>
References: <505399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505399#issuecomment-4286847656
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`solidtime-desktop` supports electron 41 since 2.5.0. I tried to build 2.5.0 and 2.6.0 but both builds fail with dependency erros:
```
❯ nix-build -A solidtime-desktop
this derivation will be built:
  /nix/store/2fa55hiv3gnhk442x06368xdfn90w39b-solidtime-desktop-0.2.6.drv
building '/nix/store/2fa55hiv3gnhk442x06368xdfn90w39b-solidtime-desktop-0.2.6.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/lld0aw651jv52adqam2yl3g9qvh2viqs-source
source root is source
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/bhz9yr33kbwi39dkl0ckfa3l0agksk46-solidtime-desktop-0.2.6-npm-deps/package-lock.json
Making cache writable
Setting npm_config_cache to /build/cache
Installing dependencies
npm warn Unknown env config "nodedir". This will stop working in the next major version of npm.
npm warn Unknown env config "platform". This will stop working in the next major version of npm.
npm warn Unknown env config "arch". This will stop working in the next major version of npm.
npm error code EUSAGE
npm error
npm error `npm ci` can only install packages when your package.json and package-lock.json or npm-shrinkwrap.json are in sync. Please update your lock file with `npm install` before continuing.
npm error
npm error Missing: @miniben90/x-win-darwin-x64@ from lock file
npm error Missing: @miniben90/x-win-linux-x64-gnu@ from lock file
npm error Missing: @miniben90/x-win-linux-x64-musl@ from lock file
npm error Missing: @miniben90/x-win-win32-arm64-msvc@ from lock file
npm error Missing: @miniben90/x-win-win32-ia32-msvc@ from lock file
npm error Missing: @miniben90/x-win-win32-x64-msvc@ from lock file
npm error Missing: @sentry/cli-linux-arm@ from lock file
npm error Missing: @sentry/cli-linux-arm64@ from lock file
npm error Missing: @sentry/cli-linux-i686@ from lock file
npm error Missing: @sentry/cli-linux-x64@ from lock file
npm error Missing: @sentry/cli-win32-arm64@ from lock file
npm error Missing: @sentry/cli-win32-i686@ from lock file
npm error Missing: @sentry/cli-win32-x64@ from lock file
npm error Missing: usocket@ from lock file
npm error Missing: @esbuild/aix-ppc64@ from lock file
npm error Missing: @esbuild/android-arm@ from lock file
npm error Missing: @esbuild/android-arm64@ from lock file
npm error Missing: @esbuild/android-x64@ from lock file
npm error Missing: @esbuild/darwin-x64@ from lock file
npm error Missing: @esbuild/freebsd-arm64@ from lock file
npm error Missing: @esbuild/freebsd-x64@ from lock file
npm error Missing: @esbuild/linux-arm@ from lock file
npm error Missing: @esbuild/linux-arm64@ from lock file
npm error Missing: @esbuild/linux-ia32@ from lock file
npm error Missing: @esbuild/linux-loong64@ from lock file
npm error Missing: @esbuild/linux-mips64el@ from lock file
npm error Missing: @esbuild/linux-ppc64@ from lock file
npm error Missing: @esbuild/linux-riscv64@ from lock file
npm error Missing: @esbuild/linux-s390x@ from lock file
npm error Missing: @esbuild/linux-x64@ from lock file
npm error Missing: @esbuild/netbsd-arm64@ from lock file
npm error Missing: @esbuild/netbsd-x64@ from lock file
npm error Missing: @esbuild/openbsd-arm64@ from lock file
npm error Missing: @esbuild/openbsd-x64@ from lock file
npm error Missing: @esbuild/openharmony-arm64@ from lock file
npm error Missing: @esbuild/sunos-x64@ from lock file
npm error Missing: @esbuild/win32-arm64@ from lock file
npm error Missing: @esbuild/win32-ia32@ from lock file
npm error Missing: @esbuild/win32-x64@ from lock file
npm error Missing: @rollup/rollup-android-arm-eabi@ from lock file
npm error Missing: @rollup/rollup-android-arm64@ from lock file
npm error Missing: @rollup/rollup-freebsd-arm64@ from lock file
npm error Missing: @rollup/rollup-freebsd-x64@ from lock file
npm error Missing: @rollup/rollup-linux-arm-gnueabihf@ from lock file
npm error Missing: @rollup/rollup-linux-arm-musleabihf@ from lock file
npm error Missing: @rollup/rollup-linux-arm64-musl@ from lock file
npm error Missing: @rollup/rollup-linux-loong64-gnu@ from lock file
npm error Missing: @rollup/rollup-linux-loong64-musl@ from lock file
npm error Missing: @rollup/rollup-linux-ppc64-gnu@ from lock file
npm error Missing: @rollup/rollup-linux-ppc64-musl@ from lock file
npm error Missing: @rollup/rollup-linux-riscv64-gnu@ from lock file
npm error Missing: @rollup/rollup-linux-riscv64-musl@ from lock file
npm error Missing: @rollup/rollup-linux-s390x-gnu@ from lock file
npm error Missing: @rollup/rollup-linux-x64-musl@ from lock file
npm error Missing: @rollup/rollup-openbsd-x64@ from lock file
npm error Missing: @rollup/rollup-openharmony-arm64@ from lock file
npm error Missing: @rollup/rollup-win32-ia32-msvc@ from lock file
npm error Missing: @rollup/rollup-win32-x64-gnu@ from lock file
npm error Missing: @esbuild/aix-ppc64@ from lock file
npm error Missing: @esbuild/android-arm@ from lock file
npm error Missing: @esbuild/android-arm64@ from lock file
npm error Missing: @esbuild/android-x64@ from lock file
npm error Missing: @esbuild/darwin-x64@ from lock file
npm error Missing: @esbuild/freebsd-arm64@ from lock file
npm error Missing: @esbuild/freebsd-x64@ from lock file
npm error Missing: @esbuild/linux-arm@ from lock file
npm error Missing: @esbuild/linux-arm64@ from lock file
npm error Missing: @esbuild/linux-ia32@ from lock file
npm error Missing: @esbuild/linux-loong64@ from lock file
npm error Missing: @esbuild/linux-mips64el@ from lock file
npm error Missing: @esbuild/linux-ppc64@ from lock file
npm error Missing: @esbuild/linux-riscv64@ from lock file
npm error Missing: @esbuild/linux-s390x@ from lock file
npm error Missing: @esbuild/linux-x64@ from lock file
npm error Missing: @esbuild/netbsd-arm64@ from lock file
npm error Missing: @esbuild/netbsd-x64@ from lock file
npm error Missing: @esbuild/openbsd-arm64@ from lock file
npm error Missing: @esbuild/openbsd-x64@ from lock file
npm error Missing: @esbuild/openharmony-arm64@ from lock file
npm error Missing: @esbuild/sunos-x64@ from lock file
npm error Missing: @esbuild/win32-arm64@ from lock file
npm error Missing: @esbuild/win32-ia32@ from lock file
npm error Missing: @esbuild/win32-x64@ from lock file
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
npm error [--strict-peer-deps] [--foreground-scripts] [--ignore-scripts]
npm error [--allow-git <all|none|root>] [--no-audit] [--no-bin-links] [--no-fund]
npm error [--dry-run]
npm error [-w|--workspace <workspace-name> [-w|--workspace <workspace-name> ...]]
npm error [--workspaces] [--include-workspace-root] [--install-links]
npm error
npm error aliases: clean-install, ic, install-clean, isntall-clean
npm error
npm error Run "npm help ci" for more info
npm error A complete log of this run can be found in: /build/cache/_logs/2026-04-21T07_51_44_545Z-debug-0.log

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `npmDepsFetcherVersion = 2` (and update `npmDepsHash`)
2. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
3. Set `npmFlags = [ "--legacy-peer-deps" ]`
```
