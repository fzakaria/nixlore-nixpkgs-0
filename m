From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bcrypt: fix cross build
Date: Thu, 04 Dec 2025 06:13:48 +0000
Message-ID: <467741.patch.d78392b61cc6@nixpkgs.nixlore.dev>
In-Reply-To: <467741@nixpkgs.nixlore.dev>
References: <467741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467741/commits/d78392b61cc654a8f72806f07d355b685e61a726
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bcrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bcrypt/default.nix b/pkgs/development/python-modules/bcrypt/default.nix
index b50cb3faef22..e8e589a48ca4 100644
--- a/pkgs/development/python-modules/bcrypt/default.nix
+++ b/pkgs/development/python-modules/bcrypt/default.nix
@@ -5,7 +5,7 @@
   rustPlatform,
   rustc,
   setuptools,
-  setuptools-rust,
+  setuptoolsRustBuildHook,
   fetchFromGitHub,
   pytestCheckHook,
   # for passthru.tests
@@ -41,10 +41,10 @@ buildPythonPackage rec {
 
   build-system = [
     setuptools
-    setuptools-rust
   ];
 
   nativeBuildInputs = [
+    setuptoolsRustBuildHook # setuptools-rust is insufficient for cross
     rustPlatform.cargoSetupHook
     cargo
     rustc
