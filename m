From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {discord,openasar}: support custom distro updater endpoints
Date: Thu, 14 May 2026 11:13:31 +0000
Message-ID: <519974.c4450171460@nixpkgs.nixlore.dev>
In-Reply-To: <519974@nixpkgs.nixlore.dev>
References: <519974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519974#issuecomment-4450171460
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

built discord successfully with OpenASAR, but stuck on "Checking for Updates". Running in term shows its failing to find some stuff in the asar:
```
[OpenAsar > BuildInfo] {
  newUpdater: true,
  releaseChannel: 'stable',
  sentryDist: 'stable-linux-x64',
  sentryRelease: 'discord-desktop-f4d9be098c10e29c53815d781d4c3b766741b8e8',
  version: '1.0.138'
}
[OpenAsar > Splash] Error: Cannot find module 'discord_desktop_core'
Require stack:
- /nix/store/kh41l87ml0vz6fcj1hz7w1863i6ksia4-discord-1.0.138/opt/Discord/resources/app.asar/bootstrap.js
- /nix/store/kh41l87ml0vz6fcj1hz7w1863i6ksia4-discord-1.0.138/opt/Discord/resources/app.asar/index.js
- 
    at Module._resolveFilename (node:internal/modules/cjs/loader:1390:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:129714)
    at defaultResolveImpl (node:internal/modules/cjs/loader:1032:19)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1037:22)
    at Module._load (node:internal/modules/cjs/loader:1199:37)
    at c._load (node:electron/js2c/node_init:2:17993)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:244:24)
    at Module.require (node:internal/modules/cjs/loader:1470:12)
    at require (node:internal/modules/helpers:147:16) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/kh41l87ml0vz6fcj1hz7w1863i6ksia4-discord-1.0.138/opt/Discord/resources/app.asar/bootstrap.js',
    '/nix/store/kh41l87ml0vz6fcj1hz7w1863i6ksia4-discord-1.0.138/opt/Discord/resources/app.asar/index.js',
    undefined
  ]
}
```
disabling OA leads to the same error as well:
```
splashScreen.launchMainWindow: false
fatal: Error: Cannot find module 'discord_desktop_core'
Require stack:
- /nix/store/kvr59yqgl7263idvw5vyg1ll0490fcan-discord-1.0.138/opt/Discord/resources/app.asar/bundle.js
Error: Cannot find module 'discord_desktop_core'
Require stack:
- /nix/store/kvr59yqgl7263idvw5vyg1ll0490fcan-discord-1.0.138/opt/Discord/resources/app.asar/bundle.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1390:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:129714)
    at defaultResolveImpl (node:internal/modules/cjs/loader:1032:19)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1037:22)
    at Module._load (node:internal/modules/cjs/loader:1199:37)
    at c._load (node:electron/js2c/node_init:2:17993)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:244:24)
    at Module.require (node:internal/modules/cjs/loader:1470:12)
    at EventEmitter.<anonymous> (/nix/store/kvr59yqgl7263idvw5vyg1ll0490fcan-discord-1.0.138/opt/Discord/resources/app.asar/bundle.js:10:12284)
splashScreen.updateSplashState launching launching {}
splashScreen.updateSplashState: Windows is null.
blackbox: 5/14/2026, 12:14:24 PM GMT+1 5 window.closed win1
blackbox: 5/14/2026, 12:14:24 PM GMT+1 6 quit -1
```
edit: and also, is the patch for openasar worth upstreaming?
