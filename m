From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/64] python3Packages.kneaddata: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:56:01 +0000
Message-ID: <572090.patch.c440d55a4a72@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/c440d55a4a72e162bcb2369ee4eaad9d7ad17de4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kneaddata/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/kneaddata/default.nix b/pkgs/development/python-modules/kneaddata/default.nix
index 310d3ad10164..2106017bc72d 100644
--- a/pkgs/development/python-modules/kneaddata/default.nix
+++ b/pkgs/development/python-modules/kneaddata/default.nix
@@ -6,7 +6,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "kneaddata";
   version = "0.12.1";
   pyproject = true;
@@ -16,13 +16,16 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "biobakery";
     repo = "kneaddata";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-biZ6lS0a81CBAAhTOb1Ol38/YagLqXA3AbMr2nBmSEw=";
   };
 
   nativeCheckInputs = [ unittestCheckHook ];
 
-  unittestFlagsArray = [ "kneaddata/tests/ '*.py'" ];
+  unittestFlags = [
+    "--start-directory=kneaddata/tests/"
+    "--pattern=*.py"
+  ];
 
   pythonImportsCheck = [ "kneaddata" ];
 
@@ -35,4 +38,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ pandapip1 ];
     mainProgram = "kneaddata";
   };
-}
+})
