From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] paperless-ngx: expose frontend as top-level overridable attr
Date: Thu, 07 May 2026 00:03:47 +0000
Message-ID: <517478.patch.0991c6004c70@nixpkgs.nixlore.dev>
In-Reply-To: <517478@nixpkgs.nixlore.dev>
References: <517478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517478/commits/0991c6004c70b571e716290d7874f2dcd316e4c1
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 2cc34729e8b9..570583fbf18c 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -63,10 +63,6 @@ python.pkgs.buildPythonApplication (
       poppler-utils
     ];
 
-    frontend = callPackage ./frontend.nix {
-      inherit (finalAttrs) src version;
-    };
-
     nltkDataDir = symlinkJoin {
       name = "paperless_ngx_nltk_data";
       paths = with nltk-data; [
@@ -207,7 +203,7 @@ python.pkgs.buildPythonApplication (
 
         mkdir -p $out/lib/paperless-ngx/static/frontend
         cp -r {src,static,LICENSE} $out/lib/paperless-ngx
-        lndir -silent ${frontend}/lib/paperless-ui/frontend $out/lib/paperless-ngx/static/frontend
+        lndir -silent ${finalAttrs.passthru.frontend}/lib/paperless-ui/frontend $out/lib/paperless-ngx/static/frontend
         chmod +x $out/lib/paperless-ngx/src/manage.py
         makeWrapper $out/lib/paperless-ngx/src/manage.py $out/bin/paperless-ngx \
           --prefix PYTHONPATH : "${pythonPath}" \
@@ -285,8 +281,10 @@ python.pkgs.buildPythonApplication (
     doCheck = !stdenv.hostPlatform.isDarwin;
 
     passthru = {
+      frontend = callPackage ./frontend.nix {
+        inherit (finalAttrs) src version;
+      };
       inherit
-        frontend
         nltkDataDir
         path
         python
