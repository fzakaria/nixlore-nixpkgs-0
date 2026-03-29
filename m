From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Sun, 29 Mar 2026 06:33:13 +0000
Message-ID: <504293.c4149556747@nixpkgs.nixlore.dev>
In-Reply-To: <504293@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#issuecomment-4149556747
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index bdec28abbf8a..3ec1606bf4af 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -20,6 +20,8 @@
   fetchFromGitHub,
   fetchgit,
   beamPackages,
+  fetchurl,
+  unzip,
   nixosTests,
   withMysql ? false,
   withPgsql ? false,
@@ -136,6 +138,17 @@ let
     "ezlib"
   ];
 
+  invitePageDeps = {
+    jquery = fetchurl {
+      url = "https://code.jquery.com/jquery-4.0.0.min.js";
+      sha256 = "39a546ea9ad97f8bfaf5d3e0e8f8556adb415e470e59007ada9759dce472adaa";
+    };
+    bootstrap = fetchurl {
+      url = "https://github.com/twbs/bootstrap/releases/download/v5.3.8/bootstrap-5.3.8-dist.zip";
+      sha256 = "3258c873cbcb1e2d81f4374afea2ea6437d9eee9077041073fd81dd579c5ba6b";
+    };
+  };
+
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ejabberd";
@@ -150,6 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
         rebar3_hex
       ];
     })
+    unzip # invitePageDeps
   ];
 
   buildInputs = [
@@ -189,13 +203,19 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withSqlite "--with-sqlite3=${sqlite.dev}";
 
-  enableParallelBuilding = true;
+  # It wants to execute two dl_invites_page_deps.sh in parallel
+  # Causing unzip conflicts
+  enableParallelBuilding = false;
 
   postPatch = ''
     patchShebangs .
     mkdir -p _build/default/lib
     touch _build/default/lib/.got
     touch _build/default/lib/.built
+    sed -i \
+      -e 's|curl .* $jquery .*|cp ${invitePageDeps.jquery} $jquery|' \
+      -e 's|curl .* $bootstrap .*|cp ${invitePageDeps.bootstrap} $bootstrap|' \
+      tools/dl_invites_page_deps.sh
   '';
 
   env.REBAR_IGNORE_DEPS = 1;
```
