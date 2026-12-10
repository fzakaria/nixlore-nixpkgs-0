From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isabelle.cvc5: fix build with cmake 4.5
Date: Thu, 10 Dec 2026 18:10:11 +0000
Message-ID: <600447.patch.47ff4fae4edc@nixpkgs.nixlore.dev>
In-Reply-To: <600447@nixpkgs.nixlore.dev>
References: <600447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600447/commits/47ff4fae4edc83563a3c1c7317c225b04a23d2c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Eamon Caton <eamon@cy2sec.comm.eng.osaka-u.ac.jp>
(cherry picked from commit 2ebab8796b073900b7192b74e8835447cf956a24)
---
 pkgs/by-name/is/isabelle/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 364d1613c35a..277fa5e14b7d 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   callPackage,
   fetchurl,
+  fetchpatch,
   fetchFromGitHub,
   gcc14Stdenv,
   coreutils,
@@ -126,7 +127,7 @@ let
         __intentionallyOverridingVersion = true;
       };
     }).overrideAttrs
-      {
+      (old: {
         version = "1.2.0";
         src = fetchFromGitHub {
           owner = "cvc5";
@@ -134,7 +135,13 @@ let
           tag = "cvc5-1.2.0";
           hash = "sha256-Um1x+XgQ5yWSoqtx1ZWbVAnNET2C4GVasIbn0eNfico=";
         };
-      };
+        patches = (old.patches or [ ]) ++ [
+          (fetchpatch {
+            url = "https://github.com/cvc5/cvc5/commit/afabed488b81710676fa81df408989d550779988.patch";
+            hash = "sha256-uNq9sUD/46RtprCRby1UqRQwHXNJNR1wc0uTSiE5yDQ=";
+          })
+        ];
+      });
 
 in
 stdenv.mkDerivation (finalAttrs: {
