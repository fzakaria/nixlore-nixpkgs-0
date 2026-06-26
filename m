From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] various: fix license breakages
Date: Fri, 26 Jun 2026 17:45:58 +0000
Message-ID: <535754.patch.a425506cd54d@nixpkgs.nixlore.dev>
In-Reply-To: <535754@nixpkgs.nixlore.dev>
References: <535754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535754/commits/a425506cd54d66b631b45a9de6028cee6f9948f7
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../resholve/python2-modules/bootstrapped-pip/default.nix | 8 +++++++-
 pkgs/servers/http/nginx/generic.nix                       | 2 +-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/resholve/python2-modules/bootstrapped-pip/default.nix b/pkgs/development/misc/resholve/python2-modules/bootstrapped-pip/default.nix
index 112ec66578bb..ba871295aa05 100644
--- a/pkgs/development/misc/resholve/python2-modules/bootstrapped-pip/default.nix
+++ b/pkgs/development/misc/resholve/python2-modules/bootstrapped-pip/default.nix
@@ -80,7 +80,13 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Version of pip used for bootstrapping";
-    license = lib.unique (pip.meta.license ++ setuptools.meta.license ++ wheel.meta.license);
+    license = lib.unique (
+      [
+        pip.meta.license
+        wheel.meta.license
+      ]
+      ++ setuptools.meta.license
+    );
     homepage = pip.meta.homepage;
   };
 }
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 9344a7310b45..52e09101fb9e 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -312,7 +312,7 @@ stdenv.mkDerivation {
         description = "Reverse proxy and lightweight webserver";
         mainProgram = "nginx";
         homepage = "https://nginx.org";
-        license = [ lib.licenses.bsd2 ] ++ lib.concatMap (m: m.meta.license) modules;
+        license = [ lib.licenses.bsd2 ] ++ lib.concatMap (m: lib.toList m.meta.license) modules;
         broken = lib.any (m: m.meta.broken or false) modules;
         platforms = lib.platforms.all;
         maintainers = with lib.maintainers; [
