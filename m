From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.pydicom: add missing pyjpegls optional dependency
Date: Sat, 16 Aug 2025 15:28:45 +0000
Message-ID: <434259.patch.e258b5f9ee00@nixpkgs.nixlore.dev>
In-Reply-To: <434259@nixpkgs.nixlore.dev>
References: <434259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434259/commits/e258b5f9ee00c372b5919c76c24c1dde926b3909
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydicom/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
index bfab7cb2f30f..dc38f30ec03b 100644
--- a/pkgs/development/python-modules/pydicom/default.nix
+++ b/pkgs/development/python-modules/pydicom/default.nix
@@ -10,6 +10,7 @@
   # optional/test dependencies
   gdcm,
   pillow,
+  pyjpegls,
   pylibjpeg-libjpeg,
   writableTmpDirAsHomeHook,
 }:
@@ -44,7 +45,7 @@ buildPythonPackage rec {
   optional-dependencies = {
     pixeldata = [
       pillow
-      #pyjpegls # not in nixpkgs
+      pyjpegls
       #pylibjpeg.optional-dependencies.openjpeg # infinite recursion
       #pylibjpeg.optional-dependencies.rle # not in nixpkgs
       pylibjpeg-libjpeg
