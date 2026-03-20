From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.charset-normalizer: 3.4.4 -> 3.4.6
Date: Fri, 20 Mar 2026 20:16:01 +0000
Message-ID: <501743.patch.66cb4d41cc04@nixpkgs.nixlore.dev>
In-Reply-To: <501743@nixpkgs.nixlore.dev>
References: <501743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501743/commits/66cb4d41cc04cc017602f0e4a2794f997e9f1859
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jawah/charset_normalizer/blob/3.4.6/CHANGELOG.md
---
 .../python-modules/charset-normalizer/default.nix     | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
index 577e1f3d105f..34bbc26a8035 100644
--- a/pkgs/development/python-modules/charset-normalizer/default.nix
+++ b/pkgs/development/python-modules/charset-normalizer/default.nix
@@ -12,21 +12,16 @@
 
 buildPythonPackage rec {
   pname = "charset-normalizer";
-  version = "3.4.4";
+  version = "3.4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "charset_normalizer";
     tag = version;
-    hash = "sha256-MtSBKG8bXUsgEPyXxMRBPPFI8mfuIETy6UVshe7yqGg=";
+    hash = "sha256-agTvOaEehTgI7JdUWWOkrKSQ0S3iiL3hkPphdiA5c4k=";
   };
 
-  postPatch = ''
-    substituteInPlace _mypyc_hook/backend.py \
-      --replace-fail "mypy>=1.4.1,<=1.18.2" "mypy"
-  '';
-
   build-system = [
     setuptools
   ]
@@ -44,10 +39,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python module for encoding and language detection";
-    mainProgram = "normalizer";
     homepage = "https://charset-normalizer.readthedocs.io/";
     changelog = "https://github.com/jawah/charset_normalizer/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "normalizer";
   };
 }
