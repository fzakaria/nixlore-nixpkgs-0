From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rxvt-unicode: fix build
Date: Thu, 01 Oct 2026 10:35:26 +0000
Message-ID: <568978.patch.aa1ca5690967@nixpkgs.nixlore.dev>
In-Reply-To: <568978@nixpkgs.nixlore.dev>
References: <568978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568978/commits/aa1ca56909674ba7b4716a0c076282bcb0d81d4b
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See http://lists.schmorp.de/pipermail/rxvt-unicode/2026q2/002707.html
---
 pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix b/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix
index bc9c3faece4f..63f771237a81 100644
--- a/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix
+++ b/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  gcc15Stdenv,
   fetchurl,
   fetchpatch,
   makeDesktopItem,
@@ -24,6 +24,8 @@
 }:
 
 let
+  stdenv = gcc15Stdenv;
+
   pname = "rxvt-unicode";
   version = "9.31";
   description = "Clone of the well-known terminal emulator rxvt";
