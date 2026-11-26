From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libhwy: add cmakeConfigModules/hasCmakeConfigModules
Date: Thu, 26 Nov 2026 09:34:04 +0000
Message-ID: <593514.patch.6c03944e4567@nixpkgs.nixlore.dev>
In-Reply-To: <593514@nixpkgs.nixlore.dev>
References: <593514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593514/commits/6c03944e4567590af1964e6a8c7742860fa5ff33
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhwy/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libhwy/package.nix b/pkgs/by-name/li/libhwy/package.nix
index 48c27c61052c..6110a0ea564a 100644
--- a/pkgs/by-name/li/libhwy/package.nix
+++ b/pkgs/by-name/li/libhwy/package.nix
@@ -104,6 +104,9 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
     };
+    tests.cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
   };
 
   meta = {
@@ -119,5 +122,8 @@ stdenv.mkDerivation (finalAttrs: {
       "libhwy"
       "libhwy-contrib"
     ];
+    cmakeConfigModules = [
+      "hwy"
+    ];
   };
 })
