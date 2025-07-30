From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Wed, 30 Jul 2025 05:44:01 +0000
Message-ID: <426636.c3134925308@nixpkgs.nixlore.dev>
In-Reply-To: <426636@nixpkgs.nixlore.dev>
References: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636#issuecomment-3134925308
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I think I understand it now, pnpm is using hard links (https://dev.to/chlorine/how-does-pnpm-work-5mh).

```
bash-5.3# ls -li node_modules/.pnpm/node-gyp@11.2.0/node_modules/node-gyp/bin/node-gyp.js $STORE_PATH/v10/files/fc/ef619089e4cb5d52085b0e1017d1839ce1f7a111f20fde490fbca0be183da2b6aca2303299d8f718116ed5ce5bc1bb4e5357b37c9fad5f6dbedba37a7c9cce-exec
7881644 -rwxr-xr-x 3 30001 30000 3414 Jul 30 05:36 /build/tmp.PBrMIT790y/v10/files/fc/ef619089e4cb5d52085b0e1017d1839ce1f7a111f20fde490fbca0be183da2b6aca2303299d8f718116ed5ce5bc1bb4e5357b37c9fad5f6dbedba37a7c9cce-exec
7881644 -rwxr-xr-x 3 30001 30000 3414 Jul 30 05:36 node_modules/.pnpm/node-gyp@11.2.0/node_modules/node-gyp/bin/node-gyp.js
```

So the files have the same inode. ~I wonder if different systems treat the hard links differently?~ In the default pnpm configuration, hard linking is used on file systems that doesn't support clone (copy on write).

After reading this documentation and checking the pnpm docs, I came up with this fix:
```
diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
index a9fc3050435b..89acb0b703c3 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
+++ b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
@@ -35,6 +35,9 @@ pnpmConfigHook() {
     popd

     pnpm config set store-dir "$STORE_PATH"
+    # Try to clone packages from the store. If cloning is not supported then fall back to copying.
+    # See: https://pnpm.io/settings#packageimportmethod
+    pnpm config set package-import-method clone-or-copy

     if [[ -n "$pnpmWorkspace" ]]; then
         echo "'pnpmWorkspace' is deprecated, please migrate to 'pnpmWorkspaces'."
```
