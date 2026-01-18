From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akku: pin Guile 3.0.10
Date: Sun, 18 Jan 2026 10:23:34 +0000
Message-ID: <481274.patch.73b26a35a44b@nixpkgs.nixlore.dev>
In-Reply-To: <481274@nixpkgs.nixlore.dev>
References: <481274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481274/commits/73b26a35a44bd322e9ef08e600c03c2bb8b9fb97
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents a breakage with the upcoming Guile 3.0.11.
---
 pkgs/tools/package-management/akku/akku.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/akku/akku.nix b/pkgs/tools/package-management/akku/akku.nix
index 4e74493e44fc..aea754d2ec04 100644
--- a/pkgs/tools/package-management/akku/akku.nix
+++ b/pkgs/tools/package-management/akku/akku.nix
@@ -1,14 +1,26 @@
 {
   lib,
   stdenv,
+  fetchurl,
   fetchFromGitLab,
   autoreconfHook,
   pkg-config,
   git,
-  guile,
+  guile_3_0,
   curl,
   nix-update-script,
 }:
+let
+  # Akku currently breaks starting with Guile 3.0.11.
+  # So we pin Guile 3.0.10 for now.
+  # https://hydra.nixos.org/build/319214800/nixlog/1/tail
+  guile_3_0_10 = guile_3_0.overrideAttrs {
+    src = fetchurl {
+      url = "mirror://gnu/guile/guile-3.0.10.tar.xz";
+      sha256 = "sha256-vXFoUX/VJjM0RtT3q4FlJ5JWNAlPvTcyLhfiuNjnY4g=";
+    };
+  };
+in
 stdenv.mkDerivation rec {
   pname = "akku";
   version = "1.1.0-unstable-2025-11-08";
@@ -27,7 +39,7 @@ stdenv.mkDerivation rec {
 
   # akku calls curl commands
   buildInputs = [
-    guile
+    guile_3_0_10
     curl
     git
   ];
