From: "Andrey Lebedev" <andreyelplus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xc3sprog: 787 -> 795
Date: Wed, 24 Sep 2025 13:06:45 +0000
Message-ID: <445790.patch.caa9da84e280@nixpkgs.nixlore.dev>
In-Reply-To: <445790@nixpkgs.nixlore.dev>
References: <445790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445790/commits/caa9da84e280f35314ee50e42549fb696c5e5405
X-GitHub-Login: andreyplus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xc3sprog/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xc/xc3sprog/package.nix b/pkgs/by-name/xc/xc3sprog/package.nix
index 52bc70ebad81..f07fcb841464 100644
--- a/pkgs/by-name/xc/xc3sprog/package.nix
+++ b/pkgs/by-name/xc/xc3sprog/package.nix
@@ -3,27 +3,31 @@
   stdenv,
   fetchsvn,
   cmake,
+  pkg-config,
   libusb-compat-0_1,
-  libftdi,
+  libftdi1,
 }:
 
 # The xc3sprog project doesn't seem to make proper releases, they only put out
 # prebuilt binary subversion snapshots on sourceforge.
 
 stdenv.mkDerivation rec {
-  version = "787";
+  version = "795";
   pname = "xc3sprog";
 
   src = fetchsvn {
     url = "https://svn.code.sf.net/p/xc3sprog/code/trunk";
-    sha256 = "1rfhms3i7375kdlg0sdg5k52ix3xv5llj2dr30vamyg7pk74y8rx";
+    sha256 = "sha256-E0MGwC3gIfl60gjGaSeSPTR5jJm9r8m7Et3402lek/w=";
     rev = version;
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
   buildInputs = [
     libusb-compat-0_1
-    libftdi
+    libftdi1
   ];
 
   cmakeFlags = [
