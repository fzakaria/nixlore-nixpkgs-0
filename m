From: "Nick Matavka" <teamhermes@gmx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux: publish nix packaging for 7.0
Date: Sat, 30 May 2026 08:16:14 +0000
Message-ID: <525871.patch.f2e68ba1047b@nixpkgs.nixlore.dev>
In-Reply-To: <525871@nixpkgs.nixlore.dev>
References: <525871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525871/commits/f2e68ba1047bdc54aad5f5c4852405525eac05c7
X-GitHub-Login: nmatavka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireshare/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wi/wireshare/package.nix b/pkgs/by-name/wi/wireshare/package.nix
index ac4470602d4b..509dd588e51a 100644
--- a/pkgs/by-name/wi/wireshare/package.nix
+++ b/pkgs/by-name/wi/wireshare/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, stdenv
-, fetchurl
-, jdk21
-, gradle
+{
+  lib,
+  stdenv,
+  fetchurl,
+  jdk21,
+  gradle,
 }:
 
 let
@@ -55,9 +56,11 @@ let
     data = ./deps.json;
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "wireshare";
   version = "7.0";
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://github.com/nmatavka/hermes-wireshare/releases/download/release/7.0/WireShare-7.0-source.tar.gz";
