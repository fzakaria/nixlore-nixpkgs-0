From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] boxfort: 0.1.4 -> 0.1.5
Date: Sun, 26 Oct 2025 03:43:52 +0000
Message-ID: <455711.patch.6e4804c5676f@nixpkgs.nixlore.dev>
In-Reply-To: <455711@nixpkgs.nixlore.dev>
References: <455711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455711/commits/6e4804c5676fcc0b6f2b3ab6aebccba320ce52b6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Snaipe/BoxFort/compare/v0.1.4...v0.1.5
---
 pkgs/by-name/bo/boxfort/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/boxfort/package.nix b/pkgs/by-name/bo/boxfort/package.nix
index 732ae3d2798d..b9a3e9cee548 100644
--- a/pkgs/by-name/bo/boxfort/package.nix
+++ b/pkgs/by-name/bo/boxfort/package.nix
@@ -2,25 +2,29 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  pkg-config,
   meson,
   ninja,
   python3Packages,
+  gitMinimal,
 }:
 
 stdenv.mkDerivation rec {
   pname = "boxfort";
-  version = "0.1.4";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "Snaipe";
     repo = "BoxFort";
     rev = "v${version}";
-    sha256 = "jmtWTOkOlqVZ7tFya3IrQjr714Y8TzAVY5Cq+RzDuRs=";
+    hash = "sha256-fgX2Ilb01qa9myuz6yiC67WKeai2m/csncS6u5and3o=";
   };
 
   nativeBuildInputs = [
     meson
     ninja
+    pkg-config
+    gitMinimal
   ];
 
   preConfigure = ''
