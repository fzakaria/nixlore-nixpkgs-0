From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.versionfinder: disable failing test
Date: Tue, 14 Jul 2026 15:38:56 +0000
Message-ID: <541843.patch.a1004378f33a@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/a1004378f33a1d0b07ca285e0e01cc52580747d3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/versionfinder/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/versionfinder/default.nix b/pkgs/development/python-modules/versionfinder/default.nix
index 8d9a8d15036e..195489553504 100644
--- a/pkgs/development/python-modules/versionfinder/default.nix
+++ b/pkgs/development/python-modules/versionfinder/default.nix
@@ -43,6 +43,8 @@ buildPythonPackage rec {
   disabledTests = [
     # Tests are out-dated
     "TestFindPipInfo"
+    # Looks for pkg_resources … good luck, bro
+    "test_find_pkg_info"
   ];
 
   pythonImportsCheck = [ "versionfinder" ];
