From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xmodem: migrate to pyproject
Date: Mon, 22 Jun 2026 17:36:11 +0000
Message-ID: <534322.patch.1f23f971a29a@nixpkgs.nixlore.dev>
In-Reply-To: <534322@nixpkgs.nixlore.dev>
References: <534322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534322/commits/1f23f971a29a42970c8241aaa11c844d0ae5e421
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xmodem/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xmodem/default.nix b/pkgs/development/python-modules/xmodem/default.nix
index feb8e524b60b..c10c76dac747 100644
--- a/pkgs/development/python-modules/xmodem/default.nix
+++ b/pkgs/development/python-modules/xmodem/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pytest,
   which,
   lrzsz,
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "xmodem";
   version = "0.4.7";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tehmaze";
@@ -19,6 +20,8 @@ buildPythonPackage rec {
     sha256 = "sha256-kwPA/lYiv6IJSKGRuH13tBofZwp19vebwQniHK7A/i8=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     pytest
     which
