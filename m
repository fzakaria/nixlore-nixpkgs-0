From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkcs11helper: 1.30.0 -> 1.31.0
Date: Tue, 11 Nov 2025 06:50:02 +0000
Message-ID: <460583.patch.b42130f31c3d@nixpkgs.nixlore.dev>
In-Reply-To: <460583@nixpkgs.nixlore.dev>
References: <460583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460583/commits/b42130f31c3d9be6269c0ab2a89ec391dc64fda6
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkcs11helper/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pk/pkcs11helper/package.nix b/pkgs/by-name/pk/pkcs11helper/package.nix
index 73699df0ead2..b7302e3d1df2 100644
--- a/pkgs/by-name/pk/pkcs11helper/package.nix
+++ b/pkgs/by-name/pk/pkcs11helper/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
   pkg-config,
   openssl,
   autoreconfHook,
@@ -9,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pkcs11-helper";
-  version = "1.30.0";
+  version = "1.31.0";
 
   src = fetchFromGitHub {
     owner = "OpenSC";
     repo = "pkcs11-helper";
     rev = "${pname}-${version}";
-    hash = "sha256-FP3y/YHsPPqey4QfxIiC4QjruuK1K2Bg+2QL2gXDT+k=";
+    hash = "sha256-0U3HK/6JmdNwus9fs6g86YrTAFVjgK/o7dQb69A5zlU=";
   };
 
   nativeBuildInputs = [
@@ -26,13 +27,15 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     homepage = "https://github.com/OpenSC/pkcs11-helper";
-    license = with licenses; [
+    license = with lib.licenses; [
       bsd3
       gpl2Only
     ];
     description = "Library that simplifies the interaction with PKCS#11 providers";
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
 }
