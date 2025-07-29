From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Tue, 29 Jul 2025 22:45:55 +0000
Message-ID: <426636.c3134287746@nixpkgs.nixlore.dev>
In-Reply-To: <426636@nixpkgs.nixlore.dev>
References: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636#issuecomment-3134287746
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for these tips, it has allowed me to debug quite extensively. However, I still have not managed to find out what is causing the issue. Adding the old `patchShebangs` function alongside the new one and running both functions and doing a diffoscope on them reveals there are no differences (except timestamps) on the two folders. I think the main issue is not the node_modules themselves, I mean they are removed before anyways. But instead the `$STORE_PATH` that contains the pnpm store dir.

The issue can be resolved in three ways:
1. Use the old patchShebang function.
2. Not remove the node_modules folder (`find -name 'node_modules' -type d -exec rm -rf {} \; || true`)
3. Restore the pnpm deps into the store dir after running the patchShebangs (`cp -Tr "$pnpmDeps" "$STORE_PATH"`)

This is a bit weird, as I cannot see any symlinks in the node_modules which is the thing being patched into the $STORE_PATH. So how could the patchShebangs function yield something that is fixed by the `cp -Tr "$pnpmDeps" "$STORE_PATH"`.

But somehow it does, so must be a link or some connection between these directory structures:
```
cp -Tr "$STORE_PATH" before
patchShebangs node_modules/{*,.*}
cp -Tr "$STORE_PATH" after
diffoscope --exclude-directory-metadata=yes before after
...
│ │ ├── +++ after/v10/files/fc
│ │ │ │   --- before/v10/files/fc/ef619089e4cb5d52085b0e1017d1839ce1f7a111f20fde490fbca0be183da2b6aca2303299d8f718116ed5ce5bc1bb4e5357b37c9fad5f6dbedba37a7c9cce-exec
│ │ │ ├── +++ after/v10/files/fc/ef619089e4cb5d52085b0e1017d1839ce1f7a111f20fde490fbca0be183da2b6aca2303299d8f718116ed5ce5bc1bb4e5357b37c9fad5f6dbedba37a7c9cce-exec
│ │ │ │ @@ -1,8 +1,8 @@
│ │ │ │ +#!/nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/bin/node
│ │ │ │ -#!/usr/bin/env node
│ │ │ │
│ │ │ │  'use strict'
│ │ │ │
│ │ │ │  process.title = 'node-gyp'
│ │ │ │
│ │ │ │  const envPaths = require('env-paths')
│ │ │ │  const gyp = require('../')
...
```

The old patchShebangs does not affect the `$STORE_PATH`:
```
cp -Tr "$STORE_PATH" before
oldPatchShebangs node_modules/{*,.*}
cp -Tr "$STORE_PATH" after
diffoscope --exclude-directory-metadata=yes before after
```

This yields no result.
```
find node_modules -type f -exec realpath {} + | grep $STORE_PATH/
```
It is really funky that this new way somehow links the node_modules files with the $STORE_PATH files. So when the node_modules is mutated with the patchShebangs, it also mutates the related $STORE_PATH files.

I just verified doing a simple append to a file in the node_modules folder will do the same change inside the pnpm store path, but it is not symlinked, so not sure what dark magic this is.

While a sed -i won't.
