From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 337 -> 338
Date: Tue, 10 Nov 2026 07:47:52 +0000
Message-ID: <585975.patch.6b8be0f9ae5b@nixpkgs.nixlore.dev>
In-Reply-To: <585975@nixpkgs.nixlore.dev>
References: <585975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585975/commits/6b8be0f9ae5b6414916bc64de7b365795e0025df
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://diffoscope.org/news/diffoscope-338-released/
Diff: https://salsa.debian.org/reproducible-builds/diffoscope/-/compare/337...338
---
 pkgs/by-name/di/diffoscope/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 8cc6ffd75b42..5c86be4b1f30 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -112,12 +112,12 @@ in
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
 python.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "337";
+  version = "338";
   pyproject = true;
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-6rE7X0nx5vdRsV8VBDtA1mrZnykjAfjpfPzJP/RYDh8=";
+    hash = "sha256-w+STkyrfHfZP5Dr6PdQmucCXzqQV1Fusx8SGHmVPGbk=";
   };
 
   outputs = [
@@ -320,11 +320,7 @@ python.pkgs.buildPythonApplication rec {
     "test_libmix_differences"
   ];
 
-  disabledTestPaths = [
-    # slight difference how files are listed
-    "tests/comparators/test_elf.py::test_lib_differences"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
     "tests/comparators/test_git.py"
     "tests/comparators/test_java.py"
     "tests/comparators/test_uimage.py"
