From: "Thibaut Smith" <thibaut.smith@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moe: 1.15 -> 1.16
Date: Wed, 11 Mar 2026 19:29:37 +0000
Message-ID: <499002.patch.3da757976b64@nixpkgs.nixlore.dev>
In-Reply-To: <499002@nixpkgs.nixlore.dev>
References: <499002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499002/commits/3da757976b64e20e17eaccb4ae0f7f9e56a3451c
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moe/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mo/moe/package.nix b/pkgs/by-name/mo/moe/package.nix
index e6f5c79bd312..011e4f69afe7 100644
--- a/pkgs/by-name/mo/moe/package.nix
+++ b/pkgs/by-name/mo/moe/package.nix
@@ -5,22 +5,15 @@
   lzip,
   ncurses,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "moe";
-  version = "1.15";
+  version = "1.16";
 
   src = fetchurl {
     url = "mirror://gnu/moe/moe-${finalAttrs.version}.tar.lz";
-    hash = "sha256-QfjIsJnOMEeUXKTgl6YNkkPpxz+7JowZShLaiw2fCmY=";
+    hash = "sha256-TCXNeJGScq6+wKf4wSYBG7Wktdh0IoB6NCMhbwoXqGg=";
   };
 
-  prePatch = ''
-    substituteInPlace window_vector.cc --replace \
-      "insert( 0U, 1," \
-      "insert( 0U, 1U,"
-  '';
-
   nativeBuildInputs = [
     lzip
   ];
@@ -49,4 +42,3 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "moe";
   };
 })
-# TODO: a configurable, global moerc file
