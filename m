From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.python-nvd3: 0.15.0 -> 0.16.0
Date: Fri, 29 Aug 2025 07:22:50 +0000
Message-ID: <438152.patch.7cadc50d13ad@nixpkgs.nixlore.dev>
In-Reply-To: <438152@nixpkgs.nixlore.dev>
References: <438152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438152/commits/7cadc50d13adeb4d0207e2e00ec7c3a2d8e4a72a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/areski/python-nvd3/compare/v0.15.0...v0.16.0

Changelog: https://github.com/areski/python-nvd3/releases/tag/v0.16.0
---
 .../python-modules/python-nvd3/default.nix        | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/python-nvd3/default.nix b/pkgs/development/python-modules/python-nvd3/default.nix
index d44f7159ede3..54006017fd58 100644
--- a/pkgs/development/python-modules/python-nvd3/default.nix
+++ b/pkgs/development/python-modules/python-nvd3/default.nix
@@ -8,16 +8,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "python-nvd3";
-  version = "0.15.0";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "areski";
     repo = "python-nvd3";
-    rev = "dc8e772597ed72f413b229856fc9a3318e57fcfc";
-    sha256 = "1vjnicszcc9j0rgb58104fk9sry5xad1xli64jana9bkx42c6x1v";
+    tag = "v${version}";
+    hash = "sha256-+J0lHAOjX3hbymjESQ6WpEnly+1Lv9o0ucIpBxTuS6s=";
   };
 
   build-system = [ setuptools ];
@@ -32,10 +32,11 @@ buildPythonPackage {
   enabledTestPaths = [ "tests.py" ];
 
   meta = {
+    description = "Python Wrapper for NVD3";
     homepage = "https://github.com/areski/python-nvd3";
-    description = "Python Wrapper for NVD3 - It's time for beautiful charts";
-    mainProgram = "nvd3";
+    changelog = "https://github.com/areski/python-nvd3/releases/tag/${src.tag}";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.ivan-tkatchev ];
+    maintainers = with lib.maintainers; [ ivan-tkatchev ];
+    mainProgram = "nvd3";
   };
 }
