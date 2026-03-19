From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] davmail: Revert "fix: temp zulu davmail"
Date: Thu, 19 Mar 2026 16:14:01 +0000
Message-ID: <501349.patch.c4ae5f6b7575@nixpkgs.nixlore.dev>
In-Reply-To: <501349@nixpkgs.nixlore.dev>
References: <501349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501349/commits/c4ae5f6b7575e5fea0cd066056fdb8adf29498fa
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 27b006f4983c74e416f59301910d0f078c597734.

As explained in
https://github.com/NixOS/nixpkgs/pull/464406#issuecomment-4027196480
---
 pkgs/by-name/da/davmail/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/davmail/package.nix b/pkgs/by-name/da/davmail/package.nix
index 45ab61b1649c..c2247c8d73e0 100644
--- a/pkgs/by-name/da/davmail/package.nix
+++ b/pkgs/by-name/da/davmail/package.nix
@@ -12,11 +12,13 @@
   libxtst,
   coreutils,
   gnugrep,
+  zulu,
   preferGtk3 ? true,
+  preferZulu ? false,
 }:
 
 let
-  jre' = jdk.override { enableJavaFX = true; };
+  jre' = (if preferZulu then zulu else jdk).override { enableJavaFX = true; };
   gtk' = if preferGtk3 then gtk3 else gtk2;
 in
 stdenv.mkDerivation (finalAttrs: {
