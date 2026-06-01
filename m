From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.ramr: fix build
Date: Mon, 01 Jun 2026 21:08:39 +0000
Message-ID: <526867.patch.25120bc96471@nixpkgs.nixlore.dev>
In-Reply-To: <526867@nixpkgs.nixlore.dev>
References: <526867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526867/commits/25120bc96471de1fdbbe4ea09bd2dc90351b19f4
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4b294800e08f..f0c4ba2b7ddb 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2004,6 +2004,10 @@ let
       postPatch = "patchShebangs configure";
     });
 
+    ramr = old.ramr.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
     roxigraph = old.roxigraph.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         LIBCLANG_PATH = "${lib.getLib pkgs.libclang}/lib";
@@ -2977,6 +2981,9 @@ let
     );
 
     lpsymphony = old.lpsymphony.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -fopenmp";
+      };
       preConfigure = ''
         patchShebangs configure
       '';
