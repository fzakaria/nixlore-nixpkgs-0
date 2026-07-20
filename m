From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] vigra: don't depends on Python by default
Date: Mon, 20 Jul 2026 17:04:33 +0000
Message-ID: <543910.patch.7753dab1cac1@nixpkgs.nixlore.dev>
In-Reply-To: <543910@nixpkgs.nixlore.dev>
References: <543910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543910/commits/7753dab1cac1d9b2c4edc52c742193cd035bcd60
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vigra/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vi/vigra/package.nix b/pkgs/by-name/vi/vigra/package.nix
index 9b06562c1485..dc8a1bc896a5 100644
--- a/pkgs/by-name/vi/vigra/package.nix
+++ b/pkgs/by-name/vi/vigra/package.nix
@@ -17,9 +17,6 @@
   nix-update,
 }:
 
-let
-  python = python3.withPackages (py: with py; [ numpy ]);
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vigra";
   version = "1.12.3";
@@ -49,7 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libtiff
     openexr
-    python
   ];
 
   postPatch = ''
@@ -59,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DWITH_OPENEXR=1"
-    "-DVIGRANUMPY_INSTALL_DIR=${placeholder "out"}/${python.sitePackages}"
   ]
   ++ lib.optionals (stdenv.hostPlatform.system == "x86_64-linux") [
     "-DCMAKE_CXX_FLAGS=-fPIC"
@@ -68,6 +63,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  postInstall = ''
+    mkdir -p "$out/bin"
+    # vigra builds vigra-config unconditionally,
+    # but somehow won't install vigra-config without the presence of Python3 and NumPy at build time.
+    # Let's install it manually as needed.
+    if [[ ! -e "''$out/bin/vigra-config" ]] && [[ ! -e "''${!outputDev}/bin/vigra-config" ]]; then
+      install -m755 bin/vigra-config "$out/bin/vigra-config"
+    fi
+  '';
+
+  preFixup = ''
+    moveToOutput bin/vigra-config "''${!outputDev}"
+    patchShebangs --build "''${!outputDev}/bin/vigra-config"
+  '';
+
   passthru = {
     tests = {
       check = finalAttrs.overrideAttrs (previousAttrs: {
