From: "Moritz Andrich" <moritz.rumpf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] quarkus: use stdenvNoCC instead of stdenv
Date: Sat, 28 Nov 2026 09:08:51 +0000
Message-ID: <594512.patch.34a5eb139b36@nixpkgs.nixlore.dev>
In-Reply-To: <594512@nixpkgs.nixlore.dev>
References: <594512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594512/commits/34a5eb139b36ecc1a5525cd4f8a7b6327edd597d
X-GitHub-Login: MoritzR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works as well and is a smaller dependency
---
 pkgs/by-name/qu/quarkus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
index 85b7f6c42370..a7e8c378acd8 100644
--- a/pkgs/by-name/qu/quarkus/package.nix
+++ b/pkgs/by-name/qu/quarkus/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   makeWrapper,
   jdk,
   testers,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "quarkus-cli";
   version = "4.0.1";
 
