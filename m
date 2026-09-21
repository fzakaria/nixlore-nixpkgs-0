From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Mon, 21 Sep 2026 20:02:13 +0000
Message-ID: <565635.c5766713478@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-5766713478
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into this.. this derivation is kind of weird, though. It uses `pkgsCross.mingwW64` to callPackage a buildGoModule with an overriden Go to disable CGO when building Go itself... not sure what's happening. See also the context in #507647.
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565635`
Commit: `ad308f5b5c966c873e14326a3d6136643017984c`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- winboat

---

winboat
<pre>npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
  • electron-builder  version=26.15.3 os=7.2.6
  • loaded configuration  file=/build/source/electron-builder.json
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=43.6.0 arch=x64 buildFromSource=false workspaceRoot=/build/source projectDir=./ appDir=./
  • installing native dependencies  arch=x64
  • preparing       moduleName=argon2 arch=x64
  • finished        moduleName=argon2 arch=x64
  • preparing       moduleName=usb arch=x64
  • finished        moduleName=usb arch=x64
  • completed installing native dependencies
  • packaging       platform=linux arch=x64 electron=43.6.0 appOutDir=dist/linux-unpacked
  • using custom unpacked Electron distribution  electronDist=/nix/store/ayihri9y57r9x76fxxzp2a0j9971kw22-electron-unwrapped-43.6.0/libexec/electron
  • copying unpacked Electron  source=/nix/store/ayihri9y57r9x76fxxzp2a0j9971kw22-electron-unwrapped-43.6.0/libexec/electron destination=/build/source/dist/linux-unpacked
  • searching for node modules  pm=npm searchDir=/build/source
  • duplicate dependency references  dependencies=[&quot;debug@4.4.3&quot;,&quot;vue@3.5.24&quot;,&quot;vue@3.5.24&quot;,&quot;vue@3.5.24&quot;,&quot;citty@0.1.6&quot;,&quot;citty@0.1.6&quot;,&quot;pkg-types@2.3.0&quot;,&quot;pkg-types@2.3.0&quot;,&quot;rc9@2.1.2&quot;,&quot;mlly@1.8.0&quot;,&quot;magic-string@0.30.21&quot;,&quot;@jridgewell/trace-mapping@0.3.31&quot;,&quot;@vueuse/shared@10.11.1&quot;,&quot;vue@3.5.24&quot;,&quot;vue@3.5.24&quot;,&quot;framesync@6.1.2&quot;,&quot;style-value-types@5.1.2&quot;,&quot;vue@3.5.24&quot;,&quot;ajv@8.20.0&quot;,&quot;type-fest@5.2.0&quot;,&quot;call-bind-apply-helpers@1.0.2&quot;,&quot;es-object-atoms@1.1.1&quot;,&quot;hasown@2.0.2&quot;,&quot;hasown@2.0.2&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/utils@1.6.0&quot;,&quot;@jimp/plugin-resize@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/utils@1.6.0&quot;,&quot;@jimp/core@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/utils@1.6.0&quot;,&quot;@jimp/core@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;image-q@4.0.0&quot;,&quot;@jimp/core@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/core@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/core@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/utils@1.6.0&quot;,&quot;@jimp/core@1.6.0&quot;,&quot;@jimp/utils@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/core@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/utils@1.6.0&quot;,&quot;@jimp/core@1.6.0&quot;,&quot;@jimp/plugin-blit@1.6.0&quot;,&quot;@jimp/plugin-resize@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/utils@1.6.0&quot;,&quot;@jimp/core@1.6.0&quot;,&quot;@jimp/plugin-crop@1.6.0&quot;,&quot;@jimp/plugin-resize@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/core@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/utils@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/utils@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/utils@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/core@1.6.0&quot;,&quot;@jimp/js-bmp@1.6.0&quot;,&quot;@jimp/js-jpeg@1.6.0&quot;,&quot;@jimp/js-png@1.6.0&quot;,&quot;@jimp/js-tiff@1.6.0&quot;,&quot;@jimp/plugin-color@1.6.0&quot;,&quot;@jimp/plugin-resize@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/utils@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/core@1.6.0&quot;,&quot;@jimp/js-jpeg@1.6.0&quot;,&quot;@jimp/js-png@1.6.0&quot;,&quot;@jimp/plugin-blit@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/core@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/core@1.6.0&quot;,&quot;@jimp/plugin-crop@1.6.0&quot;,&quot;@jimp/plugin-resize@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/utils@1.6.0&quot;,&quot;@jimp/core@1.6.0&quot;,&quot;@jimp/plugin-color@1.6.0&quot;,&quot;@jimp/plugin-hash@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;@jimp/utils@1.6.0&quot;,&quot;@jimp/types@1.6.0&quot;,&quot;vue@3.5.24&quot;,&quot;@babel/parser@7.28.5&quot;,&quot;@vue/compiler-core@3.5.24&quot;,&quot;@vue/compiler-dom@3.5.24&quot;,&quot;@vue/compiler-dom@3.5.24&quot;,&quot;@vue/reactivity@3.5.24&quot;,&quot;@vue/compiler-ssr@3.5.24&quot;,&quot;vue@3.5.24&quot;,&quot;apexcharts@4.7.0&quot;,&quot;vue@3.5.24&quot;]
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;/nix/store/sqv0ihg1l6h07cbyr8pq9pjn1gw8x0y5-winboat-guest-server-x86_64-w64-mingw32-0.9.2/bin/winboat-server.exe&#x27;: No such file or directory</pre>
