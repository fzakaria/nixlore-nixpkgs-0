From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_immich_1.138.1_=E2=86=92_1.140.1?=
Date: Thu, 28 Aug 2025 18:14:36 +0000
Message-ID: <436076.c3234481918@nixpkgs.nixlore.dev>
In-Reply-To: <436076@nixpkgs.nixlore.dev>
References: <436076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436076#issuecomment-3234481918
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my [PR branch](https://github.com/NixOS/nixpkgs/pull/437776) the NixOS test fails with
```
machine # [   12.088428] immich[926]: node:internal/modules/cjs/loader:1368
machine # [   12.089051] immich[926]:   throw err;
machine # [   12.089476] immich[926]:   ^
machine # [   12.089807] immich[926]: Error: Cannot find module 'nest-commander'
machine # [   12.090539] immich[926]: Require stack:
machine # [   12.090934] immich[926]: - /nix/store/mwbm4x3d50kiq7dzw7lx6fqz6ya6xja4-immich-1.139.4/dist/main.js
machine # [   12.091661] immich[926]:     at Function._resolveFilename (node:internal/modules/cjs/loader:1365:15)
machine # [   12.092634] immich[926]:     at defaultResolveImpl (node:internal/modules/cjs/loader:1021:19)
machine # [   12.093457] immich[926]:     at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1026:22)
machine # [   12.094336] immich[926]:     at Function._load (node:internal/modules/cjs/loader:1175:37)
machine # [   12.095105] immich[926]:     at TracingChannel.traceSync (node:diagnostics_channel:322:14)
machine # [   12.095876] immich[926]:     at wrapModuleLoad (node:internal/modules/cjs/loader:235:24)
machine # [   12.096930] immich[926]:     at Module.require (node:internal/modules/cjs/loader:1445:12)
machine # [   12.097738] immich[926]:     at require (node:internal/modules/helpers:135:16)
machine # [   12.099315] immich[926]:     at Object.<anonymous> (/nix/store/mwbm4x3d50kiq7dzw7lx6fqz6ya6xja4-immich-1.139.4/dist/main.js:3:26)
machine # [   12.100325] immich[926]:     at Module._compile (node:internal/modules/cjs/loader:1688:14) {
machine # [   12.101087] immich[926]:   code: 'MODULE_NOT_FOUND',
machine # [   12.101599] immich[926]:   requireStack: [
machine # [   12.102043] immich[926]:     '/nix/store/mwbm4x3d50kiq7dzw7lx6fqz6ya6xja4-immich-1.139.4/dist/main.js'
machine # [   12.102913] immich[926]:   ]
machine # [   12.103753] immich[926]: }
machine # [   12.104084] immich[926]: Node.js v22.18.0
```
I'm not super inclined to keep working on this for the moment, so I'm happy if others pick it up.
Btw, the error is due to broken symlinks (which is how pnpm stores node_modules).
