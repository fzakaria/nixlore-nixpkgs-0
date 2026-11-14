From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pymediainfo: modernize
Date: Sat, 14 Nov 2026 09:48:13 +0000
Message-ID: <588048.patch.7c46fde337d2@nixpkgs.nixlore.dev>
In-Reply-To: <588048@nixpkgs.nixlore.dev>
References: <588048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588048/commits/7c46fde337d21fbb5f5fe85a2bb99c24d76785cc
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replace `rec` with finallAttrs
- `--replace` -> `--replace-fail`
---
 .../python-modules/pymediainfo/default.nix         | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pymediainfo/default.nix b/pkgs/development/python-modules/pymediainfo/default.nix
index 3dc6440f5054..1e8078559c99 100644
--- a/pkgs/development/python-modules/pymediainfo/default.nix
+++ b/pkgs/development/python-modules/pymediainfo/default.nix
@@ -8,23 +8,23 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pymediainfo";
   version = "7.0.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-DV31nsxhXiTFbzA7j2UVecasyrcmVxXl1CkYbXuiFRQ=";
   };
 
   postPatch = ''
     substituteInPlace src/pymediainfo/__init__.py \
-      --replace "libmediainfo.0.dylib" \
+      --replace-fail "libmediainfo.0.dylib" \
                 "${libmediainfo}/lib/libmediainfo.0${stdenv.hostPlatform.extensions.sharedLibrary}" \
-      --replace "libmediainfo.dylib" \
+      --replace-fail "libmediainfo.dylib" \
                 "${libmediainfo}/lib/libmediainfo${stdenv.hostPlatform.extensions.sharedLibrary}" \
-      --replace "libmediainfo.so.0" \
+      --replace-fail "libmediainfo.so.0" \
                 "${libmediainfo}/lib/libmediainfo${stdenv.hostPlatform.extensions.sharedLibrary}.0"
   '';
 
@@ -51,8 +51,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python wrapper for the mediainfo library";
     homepage = "https://github.com/sbraz/pymediainfo";
-    changelog = "https://github.com/sbraz/pymediainfo/releases/tag/v${version}";
+    changelog = "https://github.com/sbraz/pymediainfo/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ philipdb ];
   };
-}
+})
