From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xpybutil: migrate to pyproject
Date: Sat, 20 Jun 2026 16:32:01 +0000
Message-ID: <533653.patch.42e7738e64b9@nixpkgs.nixlore.dev>
In-Reply-To: <533653@nixpkgs.nixlore.dev>
References: <533653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533653/commits/42e7738e64b964e4d4f7bb10a2de8685e4cb0b82
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xpybutil/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xpybutil/default.nix b/pkgs/development/python-modules/xpybutil/default.nix
index cdcc1c263942..aed7fed7ce80 100644
--- a/pkgs/development/python-modules/xpybutil/default.nix
+++ b/pkgs/development/python-modules/xpybutil/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   xcffib,
   pillow,
 }:
@@ -9,7 +10,7 @@
 buildPythonPackage rec {
   pname = "xpybutil";
   version = "0.0.6";
-  format = "setuptools";
+  pyproject = true;
 
   # Pypi only offers a wheel
   src = fetchFromGitHub {
@@ -19,8 +20,10 @@ buildPythonPackage rec {
     sha256 = "17gbqq955fcl29aayn8l0x14azc60cxgkvdxblz9q8x3l50w0xpg";
   };
 
+  build-system = [ setuptools ];
+
   # pillow is a dependency in image.py which is not listed in setup.py
-  propagatedBuildInputs = [
+  dependencies = [
     pillow
     xcffib
   ];
