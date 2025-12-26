From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dwz: 0.14 -> 0.16
Date: Fri, 26 Dec 2025 04:56:49 +0000
Message-ID: <474245.patch.99d779f02881@nixpkgs.nixlore.dev>
In-Reply-To: <474245@nixpkgs.nixlore.dev>
References: <474245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474245/commits/99d779f02881107502e455b7c7a993af5aa59e7f
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwz/package.nix | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dw/dwz/package.nix b/pkgs/by-name/dw/dwz/package.nix
index e537deec63c8..ffc8391cea14 100644
--- a/pkgs/by-name/dw/dwz/package.nix
+++ b/pkgs/by-name/dw/dwz/package.nix
@@ -3,21 +3,42 @@
   stdenv,
   fetchurl,
   elfutils,
+  xxHash,
+  dejagnu,
+  gdb,
 }:
 
 stdenv.mkDerivation rec {
   pname = "dwz";
-  version = "0.14";
+  version = "0.16";
 
   src = fetchurl {
-    url = "https://www.sourceware.org/ftp/${pname}/releases/${pname}-${version}.tar.gz";
-    sha256 = "07qdvzfk4mvbqj5z3aff7vc195dxqn1mi27w2dzs1w2zhymnw01k";
+    url = "https://www.sourceware.org/ftp/dwz/releases/dwz-${version}.tar.gz";
+    hash = "sha256-R1hT4bSebtjMLQqQnHpPwcxXHrzPxmJ4/UM0Lb4n1Q4=";
   };
 
+  postPatch = ''
+    patchShebangs --build testsuite
+  '';
+
   nativeBuildInputs = [ elfutils ];
 
+  buildInputs = [
+    xxHash
+    elfutils
+  ];
+
   makeFlags = [ "prefix=${placeholder "out"}" ];
 
+  doCheck = true;
+
+  nativeCheckInputs = [
+    dejagnu
+    gdb
+  ];
+
+  strictDeps = true;
+
   meta = {
     homepage = "https://sourceware.org/dwz/";
     description = "DWARF optimization and duplicate removal tool";
