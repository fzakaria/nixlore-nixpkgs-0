From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] python312Packages.netbox-contract: only build for python version of netbox
Date: Sun, 10 Aug 2025 09:16:44 +0000
Message-ID: <432472.patch.4db5f3a5b59c@nixpkgs.nixlore.dev>
In-Reply-To: <432472@nixpkgs.nixlore.dev>
References: <432472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432472/commits/4db5f3a5b59cff356059b603d52f9896711f1e51
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2b2728c7774f40d57a19594afab50341ee8a7b20)
---
 pkgs/development/python-modules/netbox-contract/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/netbox-contract/default.nix b/pkgs/development/python-modules/netbox-contract/default.nix
index 852ece1fc516..db29914c2706 100644
--- a/pkgs/development/python-modules/netbox-contract/default.nix
+++ b/pkgs/development/python-modules/netbox-contract/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  pythonAtLeast,
+  python,
   fetchFromGitHub,
   setuptools,
   python-dateutil,
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   version = "2.3.2";
   pyproject = true;
 
-  disabled = pythonAtLeast "3.13";
+  disabled = python.pythonVersion != netbox.python.pythonVersion;
 
   src = fetchFromGitHub {
     owner = "mlebreuil";
