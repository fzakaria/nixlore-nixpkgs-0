From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dmrconfig: fix build by pinning gcc15stdenv
Date: Fri, 02 Oct 2026 19:16:06 +0000
Message-ID: <569548.patch.04ae316c27bc@nixpkgs.nixlore.dev>
In-Reply-To: <569548@nixpkgs.nixlore.dev>
References: <569548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569548/commits/04ae316c27bca281e83c33626cf5be523a6681a9
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmrconfig/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dm/dmrconfig/package.nix b/pkgs/by-name/dm/dmrconfig/package.nix
index 80fc8a537dbf..ee68d343b9b1 100644
--- a/pkgs/by-name/dm/dmrconfig/package.nix
+++ b/pkgs/by-name/dm/dmrconfig/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
-  stdenv,
+  gcc15Stdenv,
   fetchFromGitHub,
   fetchpatch,
   libusb1,
   systemd,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+gcc15Stdenv.mkDerivation (finalAttrs: {
   pname = "dmrconfig";
   version = "1.1";
 
