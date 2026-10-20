From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/25] speexdsp: migrate to finalAttrs
Date: Tue, 20 Oct 2026 11:52:24 +0000
Message-ID: <576368.patch.17e99703209f@nixpkgs.nixlore.dev>
In-Reply-To: <576368@nixpkgs.nixlore.dev>
References: <576368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576368/commits/17e99703209f7256bd25bf5281235cc121932869
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-opus-4-8
---
 pkgs/development/libraries/speexdsp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/speexdsp/default.nix b/pkgs/development/libraries/speexdsp/default.nix
index e7392fa28bba..b900e53a7b63 100644
--- a/pkgs/development/libraries/speexdsp/default.nix
+++ b/pkgs/development/libraries/speexdsp/default.nix
@@ -8,12 +8,12 @@
   withFftw3 ? (!stdenv.hostPlatform.isMinGW),
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "speexdsp";
   version = "1.2.1";
 
   src = fetchurl {
-    url = "https://downloads.xiph.org/releases/speex/${pname}-${version}.tar.gz";
+    url = "https://downloads.xiph.org/releases/speex/speexdsp-${finalAttrs.version}.tar.gz";
     hash = "sha256-jHdzQ+SmOZVpxyq8OKlbJNtWiCyD29tsZCSl9K61TT0=";
   };
 
@@ -42,4 +42,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
-}
+})
