From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] {punes,punes-qt6}: Pin to GCC 15
Date: Tue, 20 Oct 2026 15:22:23 +0000
Message-ID: <576445.patch.6144ae2fb6f6@nixpkgs.nixlore.dev>
In-Reply-To: <576445@nixpkgs.nixlore.dev>
References: <576445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576445/commits/6144ae2fb6f62201855c77d599bf8818948cf428
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 15 seems unhappy with smth in the vendored 7zip stuff, attempts to fix it upstream have so far not been successful.
---
 pkgs/by-name/pu/punes/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/punes/package.nix b/pkgs/by-name/pu/punes/package.nix
index e599edc5ffab..d75090248e90 100644
--- a/pkgs/by-name/pu/punes/package.nix
+++ b/pkgs/by-name/pu/punes/package.nix
@@ -1,5 +1,5 @@
 {
-  stdenv,
+  gcc15Stdenv,
   lib,
   fetchFromGitHub,
   fetchpatch,
@@ -18,6 +18,9 @@
 }:
 
 let
+  # Linker failure with GCC 16
+  # https://github.com/punesemu/puNES/issues/453
+  stdenv = gcc15Stdenv;
   qtPackages = if withQt6 then qt6Packages else libsForQt5;
 in
 stdenv.mkDerivation (finalAttrs: {
