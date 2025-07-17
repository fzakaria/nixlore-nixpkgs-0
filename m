From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.plopp: 25.06.0 -> 25.07.0
Date: Thu, 17 Jul 2025 19:10:03 +0000
Message-ID: <426183.patch.0ae27c1e6d15@nixpkgs.nixlore.dev>
In-Reply-To: <426183@nixpkgs.nixlore.dev>
References: <426183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426183/commits/0ae27c1e6d15432dd808d2227b9245f30f8dec01
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/scipp/plopp/releases/tag/25.07.0
diff: https://github.com/scipp/plopp/compare/25.06.0...25.07.0
---
 pkgs/development/python-modules/plopp/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/plopp/default.nix b/pkgs/development/python-modules/plopp/default.nix
index 581dbb51e5d2..606b93b2db1f 100644
--- a/pkgs/development/python-modules/plopp/default.nix
+++ b/pkgs/development/python-modules/plopp/default.nix
@@ -35,7 +35,7 @@
 
 buildPythonPackage rec {
   pname = "plopp";
-  version = "25.06.0";
+  version = "25.07.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -104,6 +104,11 @@ buildPythonPackage rec {
       };
   };
 
+  pytestFlagsArray = [
+    # https://github.com/scipp/plopp/issues/472
+    "-Wignore::DeprecationWarning"
+  ];
+
   pythonImportsCheck = [
     "plopp"
   ];
