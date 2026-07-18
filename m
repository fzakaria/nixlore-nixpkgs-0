From: "bepz" <bepz@bepz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cppheaderparser: use finalAttrs and dependencies
Date: Sat, 18 Jul 2026 11:58:23 +0000
Message-ID: <543210.patch.5e2d6f7dc07e@nixpkgs.nixlore.dev>
In-Reply-To: <543210@nixpkgs.nixlore.dev>
References: <543210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543210/commits/5e2d6f7dc07e64a6ca33a654f168dc6f2aa2749a
X-GitHub-Login: bepz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cppheaderparser/default.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cppheaderparser/default.nix b/pkgs/development/python-modules/cppheaderparser/default.nix
index 7ba683a54e4d..6e4deaaac8b7 100644
--- a/pkgs/development/python-modules/cppheaderparser/default.nix
+++ b/pkgs/development/python-modules/cppheaderparser/default.nix
@@ -6,20 +6,20 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cppheaderparser";
   version = "2.7.4";
   pyproject = true;
 
   src = fetchPypi {
     pname = "CppHeaderParser";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-OCswQW2VsKXoUCshSBDcrCpWQykX4mUUR9Or4lPjzEI=";
   };
 
   build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ ply ];
+  dependencies = [ ply ];
 
   pythonImportsCheck = [ "CppHeaderParser" ];
 
@@ -29,4 +29,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsdOriginal;
     maintainers = with lib.maintainers; [ pamplemousse ];
   };
-}
+})
