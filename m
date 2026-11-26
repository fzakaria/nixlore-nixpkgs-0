From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcbor: add pkgConfigModules/cmakeConfigModules and tests
Date: Thu, 26 Nov 2026 14:33:47 +0000
Message-ID: <593658.patch.6c1df650f171@nixpkgs.nixlore.dev>
In-Reply-To: <593658@nixpkgs.nixlore.dev>
References: <593658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593658/commits/6c1df650f171a7d235af5c5d404b2f921c3ad4ee
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcbor/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libcbor/package.nix b/pkgs/by-name/li/libcbor/package.nix
index 1ab656477689..1b2135c91254 100644
--- a/pkgs/by-name/li/libcbor/package.nix
+++ b/pkgs/by-name/li/libcbor/package.nix
@@ -10,6 +10,7 @@
   mysql84,
   openssh,
   systemd,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -58,6 +59,12 @@ stdenv.mkDerivation (finalAttrs: {
         withCryptsetup = true;
       }
     );
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
   };
 
   __structuredAttrs = true;
@@ -68,5 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/PJK/libcbor";
     license = lib.licenses.mit;
     maintainers = [ ];
+    pkgConfigModules = [ "libcbor" ];
+    cmakeConfigModules = [ "libcbor" ];
   };
 })
