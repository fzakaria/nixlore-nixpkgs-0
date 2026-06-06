From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bluepy: migrate to pyproject
Date: Sat, 06 Jun 2026 15:03:58 +0000
Message-ID: <528823.patch.2b6ccdf9b8b9@nixpkgs.nixlore.dev>
In-Reply-To: <528823@nixpkgs.nixlore.dev>
References: <528823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528823/commits/2b6ccdf9b8b934553bb850fb23748581a64d8980
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bluepy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bluepy/default.nix b/pkgs/development/python-modules/bluepy/default.nix
index 194a2ecd830c..4e4321fc07ad 100644
--- a/pkgs/development/python-modules/bluepy/default.nix
+++ b/pkgs/development/python-modules/bluepy/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   pkg-config,
   glib,
 }:
@@ -9,13 +10,15 @@
 buildPythonPackage rec {
   pname = "bluepy";
   version = "1.3.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "1v0wjy1rz0rbwghr1z3xhdm06lqn9iig6vr5j2wmymh3w6pysw9a";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [ glib ];
   nativeBuildInputs = [ pkg-config ];
 
