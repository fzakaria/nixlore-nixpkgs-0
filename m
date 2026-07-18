From: "bepz" <bepz@bepz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cppheaderparser: migrate to pyproject
Date: Sat, 18 Jul 2026 11:58:22 +0000
Message-ID: <543210.patch.d324d23e3faa@nixpkgs.nixlore.dev>
In-Reply-To: <543210@nixpkgs.nixlore.dev>
References: <543210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543210/commits/d324d23e3faa04a36af9e1c41fececae4fc445dc
X-GitHub-Login: bepz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cppheaderparser/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cppheaderparser/default.nix b/pkgs/development/python-modules/cppheaderparser/default.nix
index 13842e83a8d5..7ba683a54e4d 100644
--- a/pkgs/development/python-modules/cppheaderparser/default.nix
+++ b/pkgs/development/python-modules/cppheaderparser/default.nix
@@ -3,12 +3,13 @@
   fetchPypi,
   ply,
   lib,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "cppheaderparser";
   version = "2.7.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "CppHeaderParser";
@@ -16,6 +17,8 @@ buildPythonPackage rec {
     hash = "sha256-OCswQW2VsKXoUCshSBDcrCpWQykX4mUUR9Or4lPjzEI=";
   };
 
+  build-system = [ setuptools ];
+
   propagatedBuildInputs = [ ply ];
 
   pythonImportsCheck = [ "CppHeaderParser" ];
