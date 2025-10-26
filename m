From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcl-language-server: bump to 68b4062 to fix build with Rust 1.89
Date: Sun, 26 Oct 2025 10:23:34 +0000
Message-ID: <455776.patch.8f256b816e8e@nixpkgs.nixlore.dev>
In-Reply-To: <455776@nixpkgs.nixlore.dev>
References: <455776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455776/commits/8f256b816e8e5c0d7b7d7b2a79c830eee2911f8a
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also:
https://github.com/kcl-lang/kcl/issues/1986
---
 pkgs/by-name/kc/kcl-language-server/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/kc/kcl-language-server/package.nix b/pkgs/by-name/kc/kcl-language-server/package.nix
index 36586717f0ff..213b14e0b27d 100644
--- a/pkgs/by-name/kc/kcl-language-server/package.nix
+++ b/pkgs/by-name/kc/kcl-language-server/package.nix
@@ -9,18 +9,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "kcl-language-server";
-  version = "0.11.2";
+  version = "0.11.2-unstable-2025-10-26";
 
   src = fetchFromGitHub {
     owner = "kcl-lang";
     repo = "kcl";
-    rev = "v${version}";
-    hash = "sha256-6XDLxTpgENhP7F51kicAJB7BNMtX4cONKJApAhqgdno=";
+    rev = "68b4062e1f6b818b2fc64cfc69ef0a692b35943d";
+    hash = "sha256-5yX9TYmn0nGlSI8jiAwxuYpBXq9ie+yVDHwcC1FLcBk=";
   };
 
   sourceRoot = "${src.name}/kclvm";
 
-  cargoHash = "sha256-eJ3Gh2l6T2DxJRQRHamPOr/ILtzsqFB497DdXVJ90RE=";
+  cargoHash = "sha256-FulW9qNVVZtOoRfm+NPwQENJU9Ib1GBzcjHxk5QS70g=";
 
   PROTOC = "${protobuf}/bin/protoc";
   PROTOC_INCLUDE = "${protobuf}/include";
