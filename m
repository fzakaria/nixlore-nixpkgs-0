From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] darwin.IOKitTools: migrate to use darwin.sourceRelease
Date: Fri, 10 Apr 2026 00:12:51 +0000
Message-ID: <508474.patch.b4d105cafaee@nixpkgs.nixlore.dev>
In-Reply-To: <508474@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474/commits/b4d105cafaee3e038dfe45affb293af23fe8ea14
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/by-name/io/IOKitTools/package.nix       | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/io/IOKitTools/package.nix b/pkgs/os-specific/darwin/by-name/io/IOKitTools/package.nix
index 7d3077b10e4e..ea0ae1c12795 100644
--- a/pkgs/os-specific/darwin/by-name/io/IOKitTools/package.nix
+++ b/pkgs/os-specific/darwin/by-name/io/IOKitTools/package.nix
@@ -1,15 +1,23 @@
 {
-  lib,
   apple-sdk,
   mkAppleDerivation,
   ncurses,
   pkg-config,
+  pkgs,
   stdenvNoCC,
 }:
 
 let
-  iokitUser = apple-sdk.sourceRelease "IOKitUser";
-  xnu = apple-sdk.sourceRelease "xnu";
+  f =
+    pkgs: prev:
+    if !pkgs.stdenv.hostPlatform.isDarwin || pkgs.stdenv.name == "bootstrap-stage0-stdenv-darwin" then
+      prev.darwin.sourceRelease
+    else
+      f pkgs.stdenv.__bootPackages pkgs;
+  bootstrapSourceRelease = f pkgs pkgs;
+  # TODO(reckenrode): Use `sourceRelease` after migration has been merged and all releases updated to the same version.
+  iokitUser = bootstrapSourceRelease "IOKitUser";
+  xnu = bootstrapSourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "IOKitTools-deps-private-headers";
