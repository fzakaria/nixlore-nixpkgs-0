From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.trsfile: modernize
Date: Mon, 08 Jun 2026 16:34:53 +0000
Message-ID: <529594.patch.90cfe6da9e0e@nixpkgs.nixlore.dev>
In-Reply-To: <529594@nixpkgs.nixlore.dev>
References: <529594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529594/commits/90cfe6da9e0ede5bc90811d2a2a967691b975463
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trsfile/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/trsfile/default.nix b/pkgs/development/python-modules/trsfile/default.nix
index 8806087725b9..156a21d63ad8 100644
--- a/pkgs/development/python-modules/trsfile/default.nix
+++ b/pkgs/development/python-modules/trsfile/default.nix
@@ -7,20 +7,20 @@
   numpy,
   pytestCheckHook,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "trsfile";
   version = "2.2.5";
 
   src = fetchFromGitHub {
     owner = "Keysight";
     repo = "python-trsfile";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-mY4L1FFg2wDWAGVadOca7GDffA05O3v317SCqHxt4F0=";
   };
 
   pyproject = true;
 
-  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
 
   build-system = [
     setuptools
@@ -39,10 +39,10 @@ buildPythonPackage rec {
     "trsfile"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Python library for reading/writing .trs files used by Riscure Inspector";
     homepage = "https://github.com/Keysight/python-trsfile";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ mach ];
   };
-}
+})
