From: "Franta Bartik" <fb@franta.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bird-lg: 1.3.11 -> 1.4.4
Date: Mon, 02 Mar 2026 15:57:10 +0000
Message-ID: <495875.patch.f22488522f87@nixpkgs.nixlore.dev>
In-Reply-To: <495875@nixpkgs.nixlore.dev>
References: <495875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495875/commits/f22488522f87eb3a12d9debabefd45125cfa5fa0
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bird-lg/package.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bi/bird-lg/package.nix b/pkgs/by-name/bi/bird-lg/package.nix
index 1ad9d568af3c..317b2f0651d5 100644
--- a/pkgs/by-name/bi/bird-lg/package.nix
+++ b/pkgs/by-name/bi/bird-lg/package.nix
@@ -2,6 +2,7 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
+  nix-update-script,
   symlinkJoin,
 }:
 let
@@ -9,13 +10,13 @@ let
     { modRoot, vendorHash }:
     buildGoModule rec {
       pname = "bird-lg-${modRoot}";
-      version = "1.3.11";
+      version = "1.4.4";
 
       src = fetchFromGitHub {
         owner = "xddxdd";
         repo = "bird-lg-go";
         rev = "v${version}";
-        hash = "sha256-C0JC8vLLEk+d6vlrtuW7tHj06K7A3HBjKXZ5Nt+2i4I=";
+        hash = "sha256-60QyqilUI0yNCTZrCyUZhQYFio0gP/Z5Lcb3btlQRaE=";
       };
 
       doDist = false;
@@ -41,19 +42,30 @@ let
 
   bird-lg-frontend = generic {
     modRoot = "frontend";
-    vendorHash = "sha256-kNysGHtOUtYGHDFDlYNzdkCXGUll105Triy4UR7UP0M=";
+    vendorHash = "sha256-tqpDH7KfpwPuOvIfx3vVclMGOMNFroiBcNb1lN0PtQc=";
   };
 
   bird-lg-proxy = generic {
     modRoot = "proxy";
-    vendorHash = "sha256-iosWHHeJyqMPF+Y01+mj70HDKWw0FAZKDpEESAwS/i4=";
+    vendorHash = "sha256-9BpsRIIidBEm+ivwFIo00H9MTH4R3kkze/W/HaH8124=";
   };
 in
 symlinkJoin {
   pname = "bird-lg";
-  inherit (bird-lg-frontend) version meta;
+  inherit (bird-lg-frontend) version meta src;
   paths = [
     bird-lg-frontend
     bird-lg-proxy
   ];
+  passthru = {
+    inherit bird-lg-frontend bird-lg-proxy;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "bird-lg-frontend"
+        "--subpackage"
+        "bird-lg-proxy"
+      ];
+    };
+  };
 }
