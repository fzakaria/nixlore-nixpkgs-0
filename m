From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] build-support/node/build-npm-package: fix npm-config-hook.sh for structuredAttrs
Date: Sat, 07 Feb 2026 14:08:59 +0000
Message-ID: <487974.patch.d66b335e05f1@nixpkgs.nixlore.dev>
In-Reply-To: <487974@nixpkgs.nixlore.dev>
References: <487974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487974/commits/d66b335e05f166bd5a88b0c170dff35e643659d4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not rely on npmDeps being exported.
---
 .../node/build-npm-package/hooks/npm-config-hook.sh           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
index 3e7fcbd69133..5962f22b572e 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
@@ -95,9 +95,9 @@ npmConfigHook() {
     fi
 
     export CACHE_MAP_PATH="$TMP/MEOW"
-    @prefetchNpmDeps@ --map-cache
+    npmDeps="$npmDeps" @prefetchNpmDeps@ --map-cache
 
-    @prefetchNpmDeps@ --fixup-lockfile "$srcLockfile"
+    npmDeps="$npmDeps" @prefetchNpmDeps@ --fixup-lockfile "$srcLockfile"
 
     local cachePath
 
