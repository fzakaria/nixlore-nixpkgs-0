From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrum: 4.8.2 -> 4.8.3
Date: Sat, 24 Oct 2026 12:41:26 +0000
Message-ID: <578306.patch.6dc1c0600b22@nixpkgs.nixlore.dev>
In-Reply-To: <578306@nixpkgs.nixlore.dev>
References: <578306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578306/commits/6dc1c0600b22102ecce460a1fbfea94fdc75127a
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 26 +++++++++------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index 176f5b4614b1..debd70b8af71 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   python3,
-  zbar,
+  zxing-cpp,
   enableQt ? true,
   qt5,
   enablePythonEcdsa ? false,
@@ -12,23 +12,14 @@
   writableTmpDirAsHomeHook,
 }:
 
-let
-  libzbar_name =
-    if stdenv.hostPlatform.isLinux then
-      "libzbar.so.0"
-    else if stdenv.hostPlatform.isDarwin then
-      "libzbar.0.dylib"
-    else
-      "libzbar${stdenv.hostPlatform.extensions.sharedLibrary}";
-in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "electrum";
-  version = "4.8.2";
+  version = "4.8.3";
   pyproject = true;
 
   src = fetchurl {
     url = "https://download.electrum.org/${finalAttrs.version}/Electrum-${finalAttrs.version}.tar.gz";
-    hash = "sha256-84zuMzyGaYbN+zBEKPp0h6/8Qpw4U/yA6YIr1CC7wik=";
+    hash = "sha256-30H6guV59yCjhZv/neCd2Yu5MHmwH6KXO3P9vb/ecog=";
   };
 
   build-system = [ python3.pkgs.setuptools ];
@@ -82,6 +73,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "attrs"
+    "certifi"
     "dnspython"
   ];
 
@@ -99,8 +91,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   postPatch =
     if enableQt then
       ''
-        substituteInPlace ./electrum/qrscanner.py \
-          --replace-fail ${libzbar_name} ${zbar.lib}/lib/libzbar${stdenv.hostPlatform.extensions.sharedLibrary}
+        substituteInPlace ./electrum/qrreader/zxing.py \
+          --replace-fail "'libZXing${stdenv.hostPlatform.extensions.sharedLibrary}'" \
+            "'${lib.getLib zxing-cpp}/lib/libZXing${stdenv.hostPlatform.extensions.sharedLibrary}'"
       ''
     else
       ''
@@ -142,6 +135,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   postCheck = ''
     $out/bin/electrum help >/dev/null
+  ''
+  + lib.optionalString enableQt ''
+    ${python3.interpreter} -c 'from electrum.qrreader import get_qr_reader; get_qr_reader()'
   '';
 
   passthru.updateScript = callPackage ./update.nix { };
@@ -158,7 +154,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     downloadPage = "https://electrum.org/#download";
     changelog = "https://github.com/spesmilo/electrum/blob/master/RELEASE-NOTES";
     license = lib.licenses.mit;
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       np
       prusnak
