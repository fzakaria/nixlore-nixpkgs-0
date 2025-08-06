From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/75] python3Packages.lcn-frontend: 0.2.5 -> 0.2.6
Date: Wed, 06 Aug 2025 20:29:41 +0000
Message-ID: <431577.patch.0bb4aa4ac1bf@nixpkgs.nixlore.dev>
In-Reply-To: <431577@nixpkgs.nixlore.dev>
References: <431577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431577/commits/0bb4aa4ac1bf27446027c889b0d7e24dd7aae50b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/alengwenus/lcn-frontend/releases/tag/0.2.6
---
 .../python-modules/lcn-frontend/default.nix            | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/lcn-frontend/default.nix b/pkgs/development/python-modules/lcn-frontend/default.nix
index 23868e1f45ec..bcfa20863289 100644
--- a/pkgs/development/python-modules/lcn-frontend/default.nix
+++ b/pkgs/development/python-modules/lcn-frontend/default.nix
@@ -7,21 +7,15 @@
 
 buildPythonPackage rec {
   pname = "lcn-frontend";
-  version = "0.2.5";
+  version = "0.2.6";
   pyproject = true;
 
   src = fetchPypi {
     pname = "lcn_frontend";
     inherit version;
-    hash = "sha256-WPjK/CzEpi9S1raEotR10n7eM06jg5ihAUKCLt8KDig=";
+    hash = "sha256-7PdUI1G8jmemjS5/rA+88YR6iugt8/9ojtuU26nFa1s=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools~=68.0" setuptools \
-      --replace-fail "wheel~=0.40.0" wheel
-  '';
-
   build-system = [ setuptools ];
 
   pythonImportsCheck = [ "lcn_frontend" ];
