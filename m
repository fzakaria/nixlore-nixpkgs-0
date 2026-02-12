From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumi.pkgs.mkPulumiPackage: cleanup unnecessary `inherit`s
Date: Thu, 12 Feb 2026 17:11:25 +0000
Message-ID: <489852.patch.7cc01bcca817@nixpkgs.nixlore.dev>
In-Reply-To: <489852@nixpkgs.nixlore.dev>
References: <489852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489852/commits/7cc01bcca817be6c191d50604fe523f88d5ab775
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `{ inherit (x) a b c; ... } // x`,
the inherited attributes are always superfluous
---
 .../pu/pulumi/extra/mk-pulumi-package.nix     | 20 ++-----------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix b/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
index 643cf73e62e2..1b48b13e4602 100644
--- a/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
+++ b/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
@@ -16,15 +16,7 @@ let
       ...
     }@args:
     buildGoModule (
-      rec {
-        inherit
-          pname
-          src
-          vendorHash
-          version
-          env
-          ;
-
+      {
         sourceRoot = "${src.name}/provider";
 
         subPackages = [ "cmd/${cmd}" ];
@@ -147,16 +139,8 @@ let
 in
 mkBasePackage (
   {
-    inherit
-      meta
-      src
-      version
-      vendorHash
-      extraLdflags
-      env
-      ;
-
     pname = repo;
+    inherit env src;
 
     nativeBuildInputs = [
       pulumi-gen
