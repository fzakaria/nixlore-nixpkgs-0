From: "jezcope" <jezcope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_mystmd_1.3.18_=E2=86=92_1.6.0?=
Date: Fri, 15 Aug 2025 10:29:21 +0000
Message-ID: <433696.c3191207624@nixpkgs.nixlore.dev>
In-Reply-To: <433696@nixpkgs.nixlore.dev>
References: <433696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433696#issuecomment-3191207624
X-GitHub-Login: jezcope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thegu5 ugh, yeah, that's the exact same error I hit when I tried to do the update myself. Anyone familiar with the nix npm ecosystem know how to diagnose and fix this?

I've added `--loglevel=verbose` to `npmFlags` and got a perhaps slightly more helpful log:

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ndcxysk0cbbj6rws0mndparg11zgmd0x-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/864a77jh776mw88a59pfqwh2c7lkjgb8-mystmd-1.6.0-npm-deps/package-lock.json
Making cache writable
Setting npm_config_cache to /build/cache
Installing dependencies
npm verbose cli /nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node /nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/npm
npm info using npm@10.9.2
npm info using node@v22.17.0
npm verbose title npm ci
npm verbose argv "ci" "--ignore-scripts" "--legacy-peer-deps" "--loglevel" "verbose" "--no-color"
npm verbose logfile logs-max:10 dir:/build/cache/_logs/2025-08-15T10_28_32_166Z-
npm verbose logfile /build/cache/_logs/2025-08-15T10_28_32_166Z-debug-0.log
npm http fetch GET https://registry.npmjs.org/npm attempt 1 failed with EAI_AGAIN
npm verbose stack Error: request to https://registry.npmjs.org/hastscript failed: cache mode is 'only-if-cached' but no cached response is available.
npm verbose stack     at cacheFetch (/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
npm verbose stack     at async fetch (/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:98:7)
npm verbose stack     at async RegistryFetcher.packument (/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/lib/node_modules/npm/node_modules/pacote/lib/registry.js:90:19)
npm verbose stack     at async RegistryFetcher.manifest (/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/lib/node_modules/npm/node_modules/pacote/lib/registry.js:128:23)
npm verbose stack     at async #fetchManifest (/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:1202:20)
npm verbose stack     at async #nodeFromEdge (/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:1040:19)
npm verbose stack     at async #buildDepStep (/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:904:11)
npm verbose stack     at async Arborist.buildIdealTree (/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:181:7)
npm verbose stack     at async CI.exec (/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/lib/node_modules/npm/lib/commands/ci.js:63:5)
npm verbose stack     at async Npm.exec (/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/lib/node_modules/npm/lib/npm.js:207:9)
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/hastscript failed: cache mode is 'only-if-cached' but no cached response is available.
npm verbose cwd /build/source
npm verbose os Linux 6.15.7-xanmod1
npm verbose node v22.17.0
npm verbose npm  v10.9.2
npm verbose exit 1
npm verbose code 1
npm error A complete log of this run can be found in: /build/cache/_logs/2025-08-15T10_28_32_166Z-debug-0.log

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```
