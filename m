From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.diffimg: migrate to pyproject
Date: Sun, 09 Aug 2026 03:11:03 +0000
Message-ID: <550680.patch.c28d231b8448@nixpkgs.nixlore.dev>
In-Reply-To: <550680@nixpkgs.nixlore.dev>
References: <550680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550680/commits/c28d231b84484d75157ef599340a26f3ca3d29e7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a
---
 pkgs/development/python-modules/diffimg/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/diffimg/default.nix b/pkgs/development/python-modules/diffimg/default.nix
index 183af28cf4fb..d1f5cd738682 100644
--- a/pkgs/development/python-modules/diffimg/default.nix
+++ b/pkgs/development/python-modules/diffimg/default.nix
@@ -5,12 +5,13 @@
   pillow,
   unittestCheckHook,
   pythonAtLeast,
+  setuptools,
 }:
 
 buildPythonPackage {
   pname = "diffimg";
   version = "0.3.0"; # github recognized 0.1.3, there's a v0.1.5 tag and setup.py says 0.3.0
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nicolashahn";
@@ -30,7 +31,9 @@ buildPythonPackage {
       --replace-warn "3503192421617232" "3503192421617233"
   '';
 
-  propagatedBuildInputs = [ pillow ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pillow ];
 
   pythonImportsCheck = [ "diffimg" ];
 
