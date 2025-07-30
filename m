From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Wed, 30 Jul 2025 05:23:02 +0000
Message-ID: <426636.c3134892111@nixpkgs.nixlore.dev>
In-Reply-To: <426636@nixpkgs.nixlore.dev>
References: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636#issuecomment-3134892111
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess then the "real" fix is restoring the cache after the patching, if we cannot figure out a way to untangle the files. This works for both cases.

The reason the other fix worked for renovate is that when the node_modules were there, it bypassed the cache and didn't need to use it. But I guess in zipline's case it needed something more from the cache.

I'm guessing the reason why the cache gets broken is because pnpm does some integrity check and don't like that the cache was mutated and thus the hash is not matching, so it scraps that cache.

So both `renovate` and `zipline` also builds successfully with this patch:
```
〉git diff @ pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
index a9fc3050435b..68d1cdbd25ac 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
+++ b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
@@ -73,6 +73,8 @@ pnpmConfigHook() {
     echo "Patching scripts"

     patchShebangs node_modules/{*,.*}
+    # Hack to restore the mutation of STORE_PATH that happens in some environments.
+    cp -Tr "$pnpmDeps" "$STORE_PATH"

     if [ -n "${pnpmRoot-}" ]; then
       popd
```
