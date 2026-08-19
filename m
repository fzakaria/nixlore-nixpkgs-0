From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poop: 0.5.0 -> 0.5.0-unstable-2026-05-04, zig_0_13 -> zig_0_16
Date: Wed, 19 Aug 2026 23:38:37 +0000
Message-ID: <554520.patch.c4c22fe4bec6@nixpkgs.nixlore.dev>
In-Reply-To: <554520@nixpkgs.nixlore.dev>
References: <554520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554520/commits/c4c22fe4bec6c78b5c78d27550306740eabb31bb
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zig 0.13 will soon be removed from nixpkgs as it depends on llvm 18.
poop needs to be updated to a newer zig version, and this has been done
upstream, but a release has not yet been cut. accordingly, we update to
the latest upstream commit in order to get support for zig 0.13.
---
 pkgs/by-name/po/poop/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/poop/package.nix b/pkgs/by-name/po/poop/package.nix
index 18fc82adc275..e88e7607b166 100644
--- a/pkgs/by-name/po/poop/package.nix
+++ b/pkgs/by-name/po/poop/package.nix
@@ -2,22 +2,22 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  zig_0_13,
+  zig_0_16,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "poop";
-  version = "0.5.0";
+  version = "0.5.0-unstable-2026-05-04";
 
   src = fetchFromGitHub {
     owner = "andrewrk";
     repo = "poop";
-    tag = finalAttrs.version;
-    hash = "sha256-zrqR/TTELhsBIX42PysFsHPRs8Lx/zHcmi+VMDw1SdQ=";
+    rev = "e1a802d19a4b8267e2fa79c3ede15c09357b31c9";
+    hash = "sha256-cT9ueK4VrPR9qv4qS9suvm8P2bAywDYlxnDU183aBrA=";
   };
 
   nativeBuildInputs = [
-    zig_0_13
+    zig_0_16
   ];
 
   meta = {
