From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinyio: fix build
Date: Fri, 20 Mar 2026 00:30:27 +0000
Message-ID: <501477.patch.33a531b378a3@nixpkgs.nixlore.dev>
In-Reply-To: <501477@nixpkgs.nixlore.dev>
References: <501477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501477/commits/33a531b378a3d7ea6a4dc32e816f19f170c8466f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinyio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tinyio/default.nix b/pkgs/development/python-modules/tinyio/default.nix
index d969137dc5f0..13f887fdf00d 100644
--- a/pkgs/development/python-modules/tinyio/default.nix
+++ b/pkgs/development/python-modules/tinyio/default.nix
@@ -9,6 +9,7 @@
 
   # tests
   pytestCheckHook,
+  trio,
 }:
 
 buildPythonPackage rec {
@@ -31,6 +32,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    trio
   ];
 
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
