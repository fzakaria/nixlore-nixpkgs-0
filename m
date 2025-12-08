From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/knot-resolver: default package to the passed through and overwritten package of the manager
Date: Mon, 08 Dec 2025 01:32:54 +0000
Message-ID: <468844.patch.4619234604ec@nixpkgs.nixlore.dev>
In-Reply-To: <468844@nixpkgs.nixlore.dev>
References: <468844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468844/commits/4619234604ecb0b870cfd903fb8343d736dee3d6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/knot-resolver.nix | 2 +-
 pkgs/by-name/kn/knot-resolver-manager_6/package.nix | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/knot-resolver.nix b/nixos/modules/services/networking/knot-resolver.nix
index 9ae940182a30..acf3a74cd937 100644
--- a/nixos/modules/services/networking/knot-resolver.nix
+++ b/nixos/modules/services/networking/knot-resolver.nix
@@ -36,7 +36,7 @@ in
         If you want to use knot-resolver 5, please use services.kresd.
       '';
     };
-    package = lib.mkPackageOption pkgs "knot-resolver_6" {
+    package = lib.mkPackageOption pkgs "knot-resolver-manager_6.knot-resolver" {
       example = "knot-resolver_6.override { extraFeatures = true; }";
     };
     managerPackage = lib.mkPackageOption pkgs "knot-resolver-manager_6" { };
diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
index d9242a886a32..0f10f208e7be 100644
--- a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
@@ -71,6 +71,10 @@ python3Packages.buildPythonPackage {
     "test_proxy_rehandshake_tls12"
   ];
 
+  passthru = {
+    inherit knot-resolver;
+  };
+
   meta = knot-resolver.meta // {
     mainProgram = "knot-resolver";
   };
