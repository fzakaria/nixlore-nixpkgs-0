From: "Shaw Vrana" <shaw@vranix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commafeed: add nix-update-script
Date: Wed, 26 Aug 2026 19:29:19 +0000
Message-ID: <556814.patch.0a5fe9bc2394@nixpkgs.nixlore.dev>
In-Reply-To: <556814@nixpkgs.nixlore.dev>
References: <556814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556814/commits/0a5fe9bc23949d06406afc76eef77f3ad5804bfe
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commafeed/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/commafeed/package.nix b/pkgs/by-name/co/commafeed/package.nix
index 07f90cee6a01..54044fd9ff75 100644
--- a/pkgs/by-name/co/commafeed/package.nix
+++ b/pkgs/by-name/co/commafeed/package.nix
@@ -10,6 +10,7 @@
   nixosTests,
   writeText,
   stdenv,
+  nix-update-script,
 }:
 let
   version = "7.3.0";
@@ -93,7 +94,16 @@ maven.buildMavenPackage {
     runHook postInstall
   '';
 
-  passthru.tests = nixosTests.commafeed;
+  passthru = {
+    inherit frontend;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+      ];
+    };
+    tests = nixosTests.commafeed;
+  };
 
   meta = {
     description = "Google Reader inspired self-hosted RSS reader";
