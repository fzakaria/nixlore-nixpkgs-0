From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket: make lib paths consistent
Date: Sat, 16 Aug 2025 03:34:02 +0000
Message-ID: <434133.patch.f6a31317fe5e@nixpkgs.nixlore.dev>
In-Reply-To: <434133@nixpkgs.nixlore.dev>
References: <434133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434133/commits/f6a31317fe5ed991138f393cd73ca3019a2cf169
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/racket/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ra/racket/package.nix b/pkgs/by-name/ra/racket/package.nix
index 45ee63f0ec7e..82be2c38d614 100644
--- a/pkgs/by-name/ra/racket/package.nix
+++ b/pkgs/by-name/ra/racket/package.nix
@@ -26,13 +26,6 @@
 let
   minimal = racket-minimal.override { inherit disableDocs; };
 
-  makeLibPaths = lib.concatMapStringsSep " " (
-    lib.flip lib.pipe [
-      lib.getLib
-      (x: ''"${x}/lib"'')
-    ]
-  );
-
   manifest = lib.importJSON ./manifest.json;
   inherit (stdenv.hostPlatform) isDarwin;
 in
@@ -71,7 +64,6 @@ minimal.overrideAttrs (
 
     preBuild =
       let
-        libPaths = makeLibPaths finalAttrs.buildInputs;
         libPathsVar = if isDarwin then "DYLD_FALLBACK_LIBRARY_PATH" else "LD_LIBRARY_PATH";
       in
       /*
@@ -79,7 +71,13 @@ minimal.overrideAttrs (
         dependencies, which is integrated into the build process of Racket
       */
       ''
-        for lib_path in ${libPaths}; do
+        for lib_path in $( \
+            echo "$NIX_LDFLAGS" \
+              | tr ' ' '\n' \
+              | grep '^-L' \
+              | sed 's/^-L//' \
+              | awk '!seen[$0]++' \
+        ); do
             addToSearchPath ${libPathsVar} $lib_path
         done
       ''
