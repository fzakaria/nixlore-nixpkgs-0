From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/25] libwpe: migrate to finalAttrs
Date: Tue, 20 Oct 2026 11:52:13 +0000
Message-ID: <576368.patch.b47dd3db4d23@nixpkgs.nixlore.dev>
In-Reply-To: <576368@nixpkgs.nixlore.dev>
References: <576368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576368/commits/b47dd3db4d23220b17326d05391b3908634788a6
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-opus-4-8
---
 pkgs/by-name/li/libwpe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libwpe/package.nix b/pkgs/by-name/li/libwpe/package.nix
index 1fedbd2d6ea9..50ace3909d2c 100644
--- a/pkgs/by-name/li/libwpe/package.nix
+++ b/pkgs/by-name/li/libwpe/package.nix
@@ -10,12 +10,12 @@
   libx11,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libwpe";
   version = "1.16.3";
 
   src = fetchurl {
-    url = "https://wpewebkit.org/releases/libwpe-${version}.tar.xz";
+    url = "https://wpewebkit.org/releases/libwpe-${finalAttrs.version}.tar.xz";
     hash = "sha256-yID6jWB7Kqbq3efW1jArE5brw4No/iMy+iDhk8fuFCA=";
   };
 
@@ -38,4 +38,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.linux;
   };
-}
+})
