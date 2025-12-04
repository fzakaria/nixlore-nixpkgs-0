From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tiktoken: fix cross build
Date: Thu, 04 Dec 2025 10:22:20 +0000
Message-ID: <467796.patch.b2228a531950@nixpkgs.nixlore.dev>
In-Reply-To: <467796@nixpkgs.nixlore.dev>
References: <467796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467796/commits/b2228a5319507678ed1015dfb24077cc29014f19
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tiktoken/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tiktoken/default.nix b/pkgs/development/python-modules/tiktoken/default.nix
index db54ea0b2c82..ae8efc7b737b 100644
--- a/pkgs/development/python-modules/tiktoken/default.nix
+++ b/pkgs/development/python-modules/tiktoken/default.nix
@@ -8,7 +8,7 @@
   cargo,
   rustc,
   setuptools,
-  setuptools-rust,
+  setuptoolsRustBuildHook,
   libiconv,
   requests,
   regex,
@@ -38,7 +38,6 @@ buildPythonPackage {
 
   build-system = [
     setuptools
-    setuptools-rust
   ];
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -53,7 +52,7 @@ buildPythonPackage {
 
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
-    setuptools-rust
+    setuptoolsRustBuildHook # setuptools-rust is not sufficient for cross
     cargo
     rustc
   ];
