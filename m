From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CommaFeed before 7.5.0 HTML Injection via Username in Password Recovery Email
Date: Tue, 08 Dec 2026 17:00:38 +0000
Message-ID: <599393.c7524407000@nixpkgs.nixlore.dev>
In-Reply-To: <599393@nixpkgs.nixlore.dev>
References: <599393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599393#issuecomment-7524407000
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates to commafeed are failing with the following error that I haven't figured out how to resolve. Any help appreciated:
```
Executing npmBuildHook
npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.

> commafeed-client@0.0.0 build
> tsc && vite build

vite v8.4.0 building client environment for production...
/build/source/commafeed-client/node_modules/@biomejs/biome/bin/biome:70
                throw result.error;
                ^

Error: spawnSync /build/source/commafeed-client/node_modules/@biomejs/cli-linux-x64/biome ENOENT
    at Object.spawnSync (node:internal/child_process:1191:20)
    at Object.spawnSync (node:child_process:929:24)
    at Object.<anonymous> (/build/source/commafeed-client/node_modules/@biomejs/biome/bin/biome:51:42)
    at Module._compile (node:internal/modules/cjs/loader:1929:14)
    at Object..js (node:internal/modules/cjs/loader:2060:10)
    at Module.load (node:internal/modules/cjs/loader:1651:32)
    at Module._load (node:internal/modules/cjs/loader:1443:12)
    at wrapModuleLoad (node:internal/modules/cjs/loader:261:19)
    at Module.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:154:5)
    at node:internal/main/run_main_module:33:47 {
  errno: -2,
  code: 'ENOENT',
  syscall: 'spawnSync /build/source/commafeed-client/node_modules/@biomejs/cli-linux-x64/biome',
  path: '/build/source/commafeed-client/node_modules/@biomejs/cli-linux-x64/biome',
  spawnargs: [ 'check', '--error-on-warnings' ]
}

Node.js v24.22.3
^Mtransforming (2) src/main.tsx^Mtransforming (25) src/App.tsx^Mtransforming (983) src/i18n.ts^Mtransforming (1029) src/components/Loader.tsx
ERROR: `npm run build [...]` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
```
