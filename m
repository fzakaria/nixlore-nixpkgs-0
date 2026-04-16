From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby-terminal: init at 1.0.230
Date: Thu, 16 Apr 2026 20:25:59 +0000
Message-ID: <439818.c4263177659@nixpkgs.nixlore.dev>
In-Reply-To: <439818@nixpkgs.nixlore.dev>
References: <439818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439818#issuecomment-4263177659
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashed all commits into one, added myself as maintainer, bumped electron, fixed some overridability problems, cleaned stuff up. Should be good to go now. The patch I added is because `node-abi` doesn't know that electron 41 exists, so that's temporary until tabby gets a new release I suppose.

The `node-abi` error I'm talking about
```
Error: Could not detect abi for version 41.2.0 and runtime electron.  Updating "node-abi" might help solve this issue if it is a new release of electron
    at getAbi (file:///build/source/node_modules/node-abi/index.js:32:9)
    at get ABI (file:///build/source/node_modules/@electron/rebuild/lib/rebuild.js:79:31)
    at PrebuildInstall.prebuiltModuleExists (file:///build/source/node_modules/@electron/rebuild/lib/module-type/prebuild-install.js:54:153)
    at ModuleRebuilder.prebuildInstallNativeModuleExists (file:///build/source/node_modules/@electron/rebuild/lib/module-rebuilder.js:48:37)
    at Rebuilder.rebuildModuleAt (file:///build/source/node_modules/@electron/rebuild/lib/rebuild.js:136:35)
    at file:///build/source/node_modules/@electron/rebuild/lib/rebuild.js:93:43
    at Rebuilder.rebuild (file:///build/source/node_modules/@electron/rebuild/lib/rebuild.js:101:23)
    at async file:///build/source/node_modules/@electron/rebuild/lib/cli.js:130:9
```
