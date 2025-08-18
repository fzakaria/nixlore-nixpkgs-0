From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] softhsm: fix src to use Github
Date: Mon, 18 Aug 2025 09:23:37 +0000
Message-ID: <434683.patch.f759c02ff26a@nixpkgs.nixlore.dev>
In-Reply-To: <434683@nixpkgs.nixlore.dev>
References: <434683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434683/commits/f759c02ff26aaa9ea98217ac42cfd7b245bb4acb
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Softhsm sources are no longer available, switch to GitHub.
After changing the sources, I was no longer able to compile
softhsm, as no makefile is included in the tag version there.
Add autoreconfHook to fix this.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/so/softhsm/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/softhsm/package.nix b/pkgs/by-name/so/softhsm/package.nix
index 19be262667a4..a13d0410fa28 100644
--- a/pkgs/by-name/so/softhsm/package.nix
+++ b/pkgs/by-name/so/softhsm/package.nix
@@ -1,9 +1,10 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   botan2,
   sqlite,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -11,11 +12,17 @@ stdenv.mkDerivation rec {
   pname = "softhsm";
   version = "2.6.1";
 
-  src = fetchurl {
-    url = "https://dist.opendnssec.org/source/${pname}-${version}.tar.gz";
-    hash = "sha256-YSSUcwVLzRgRUZ75qYmogKe9zDbTF8nCVFf8YU30dfI=";
+  src = fetchFromGitHub {
+    owner = "softhsm";
+    repo = "SoftHSMv2";
+    rev = "${version}";
+    hash = "sha256-sx0ceVY795JbtKbQGAVFllB9UJfTdgd242d6c+s1tBw=";
   };
 
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
   configureFlags = [
     "--with-crypto-backend=botan"
     "--with-botan=${lib.getDev botan2}"
