From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.keystone-engine: migrate to pyproject
Date: Sun, 07 Jun 2026 21:30:48 +0000
Message-ID: <529264.patch.8ed9825578f2@nixpkgs.nixlore.dev>
In-Reply-To: <529264@nixpkgs.nixlore.dev>
References: <529264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529264/commits/8ed9825578f27bf02b33a5e98556b9b5d87b2715
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/keystone-engine/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/keystone-engine/default.nix b/pkgs/development/python-modules/keystone-engine/default.nix
index b6f511d68e82..a9d537cbc8c1 100644
--- a/pkgs/development/python-modules/keystone-engine/default.nix
+++ b/pkgs/development/python-modules/keystone-engine/default.nix
@@ -3,13 +3,14 @@
   stdenv,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   keystone,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "keystone-engine";
   version = "0.9.2";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -18,6 +19,10 @@ buildPythonPackage (finalAttrs: {
     sha256 = "1xahdr6bh3dw5swrc2r8kqa8ljhqlb7k2kxv5mrw5rhcmcnzcyig";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   setupPyBuildFlags = lib.optionals stdenv.hostPlatform.isLinux [
     "--plat-name"
     "linux"
