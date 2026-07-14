From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-ui-canonical: Use stdenvNoCC
Date: Tue, 14 Jul 2026 00:12:43 +0000
Message-ID: <541636.patch.7fe5c426ee36@nixpkgs.nixlore.dev>
In-Reply-To: <541636@nixpkgs.nixlore.dev>
References: <541636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541636/commits/7fe5c426ee369c6a2ff1670b199425dcbff49051
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A C compiler is not needed to build this package, so stdenvNoCC is
enough.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit d6efce881a22ca0c0b7de3ed00b4c0b08f6ce020)
---
 pkgs/by-name/in/incus-ui-canonical/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/incus-ui-canonical/package.nix b/pkgs/by-name/in/incus-ui-canonical/package.nix
index c62569a7ac3f..a66cfe3d0b2c 100644
--- a/pkgs/by-name/in/incus-ui-canonical/package.nix
+++ b/pkgs/by-name/in/incus-ui-canonical/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   fetchFromGitHub,
   fetchYarnDeps,
@@ -18,7 +18,7 @@ let
     hash = "sha256-f0vd/Xp/kBbZkg6CBM4cZPlwg5WUL/zv3mCAEmugzCE=";
   };
 in
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "incus-ui-canonical";
   version = "0.19.9";
 
