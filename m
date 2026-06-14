From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] backintime-common: `__structuredAttrs`, `strictDeps`, `enableParallelBuilding`
Date: Sun, 14 Jun 2026 16:49:32 +0000
Message-ID: <531716.patch.be6a0d69f7b7@nixpkgs.nixlore.dev>
In-Reply-To: <531716@nixpkgs.nixlore.dev>
References: <531716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531716/commits/be6a0d69f7b7c946454942fd1a25cb6c645e0ab5
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix store make-content-addressed` gives the same output
before and after this change.
---
 pkgs/by-name/ba/backintime-common/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/backintime-common/package.nix b/pkgs/by-name/ba/backintime-common/package.nix
index 61cb8657d877..cd66e8c91767 100644
--- a/pkgs/by-name/ba/backintime-common/package.nix
+++ b/pkgs/by-name/ba/backintime-common/package.nix
@@ -15,6 +15,7 @@
   gnugrep,
   man,
   asciidoctor,
+  bashNonInteractive,
 }:
 
 let
@@ -46,6 +47,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/33Lx62S/9RcqrfJumE6/o3KnAObBa3DcmuGkcOXIQE=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
   outputs = [
     "out"
     "man"
@@ -55,12 +59,13 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     gettext
+    asciidoctor
+    man
   ];
 
   buildInputs = [
     python'
-    man
-    asciidoctor
+    bashNonInteractive
   ];
 
   installFlags = [ "DEST=$(out)" ];
