From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tiktoken: fix cross build
Date: Thu, 04 Dec 2025 08:06:56 +0000
Message-ID: <467762.patch.38f7c0d4fed0@nixpkgs.nixlore.dev>
In-Reply-To: <467762@nixpkgs.nixlore.dev>
References: <467762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467762/commits/38f7c0d4fed0d0f76f7f59ccf1c838b60bf9758d
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tiktoken/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tiktoken/default.nix b/pkgs/development/python-modules/tiktoken/default.nix
index dc6270518095..012fb7b8c686 100644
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
