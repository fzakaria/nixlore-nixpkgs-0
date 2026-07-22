From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeipa: 4.12.5 -> 4.13.1
Date: Wed, 22 Jul 2026 11:29:08 +0000
Message-ID: <544515.patch.383eb549a95d@nixpkgs.nixlore.dev>
In-Reply-To: <544515@nixpkgs.nixlore.dev>
References: <544515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544515/commits/383eb549a95d807b392f2aa511f6cdc1429d8c3e
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.freeipa.org/release-notes/4-13-0.html
https://www.freeipa.org/release-notes/4-13-1.html
---
 pkgs/by-name/fr/freeipa/package.nix | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/fr/freeipa/package.nix b/pkgs/by-name/fr/freeipa/package.nix
index 6813e656de96..fc1bcd8c92db 100644
--- a/pkgs/by-name/fr/freeipa/package.nix
+++ b/pkgs/by-name/fr/freeipa/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchurl,
-  fetchpatch,
   pkg-config,
   autoconf,
   automake,
@@ -75,26 +74,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "freeipa";
-  version = "4.12.5";
+  version = "4.13.1";
 
   src = fetchurl {
     url = "https://releases.pagure.org/freeipa/freeipa-${finalAttrs.version}.tar.gz";
-    hash = "sha256-jvXS9Hx9VGFccFL19HogfH15JVIW7pc3/TY1pOvJglM=";
+    hash = "sha256-U1MSfXxWynK8LUWDdtRX+LDMRRzb0x3Hk5qIBY6RUnw=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "support-pyca-44.0";
-      url = "https://github.com/freeipa/freeipa/pull/7619/commits/2dc4133920fe58ce414c545102c74173d40d1997.patch";
-      hash = "sha256-PROnPc/1qS3hcO8s5sel55tsyZ1VPjEKLcua8Pd4DP0=";
-    })
-    (fetchpatch {
-      name = "fix-tripledes-cipher-warnings";
-      url = "https://github.com/freeipa/freeipa/pull/7619/commits/e2bf6e4091c7b5320ec6387dab2d5cabe4a9a42d.patch";
-      hash = "sha256-AyMK0hjXMrFK4/qIcjPMFH9DKvnvYOK2QS83Otcc+l4=";
-    })
-  ];
-
   nativeBuildInputs = [
     python3Packages.wrapPython
     jre
