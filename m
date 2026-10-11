From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] katvan: 0.12.1 -> 0.14.0
Date: Sun, 11 Oct 2026 13:51:37 +0000
Message-ID: <572816.patch.bdb245b65b77@nixpkgs.nixlore.dev>
In-Reply-To: <572816@nixpkgs.nixlore.dev>
References: <572816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572816/commits/bdb245b65b77c77bf04aad8ce0309b20d63b8932
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/IgKh/katvan/compare/v0.12.1...v0.14.0

Changelog: https://github.com/IgKh/katvan/blob/v0.14.0/CHANGELOG.md
---
 pkgs/by-name/ka/katvan/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/katvan/package.nix b/pkgs/by-name/ka/katvan/package.nix
index 5aa00c4cae75..e78bb4070797 100644
--- a/pkgs/by-name/ka/katvan/package.nix
+++ b/pkgs/by-name/ka/katvan/package.nix
@@ -20,11 +20,14 @@
 
   # checkInputs
   gtest,
+
+  # passthru
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "katvan";
-  version = "0.12.1";
+  version = "0.14.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -32,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "IgKh";
     repo = "katvan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WyPiRj/5So/1vjAytnXoldwYMG++tuLl0B0v31BeJxY=";
+    hash = "sha256-bbVwnvJgirdXE8zvAH5B7txxMpv+Wgvj9EIThR2s1AA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -42,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       cargoRoot
       ;
-    hash = "sha256-p5cMFCuDy17uMoy99R8l+e6iQcbNXSavFj0sBRRsMwo=";
+    hash = "sha256-xgujm9umsl6tZ/c7enXKZNcAUnV7UsMS3L+O/kEERdk=";
   };
 
   # The CMakeLists files used by upstream issue a `cargo install` command to
@@ -89,6 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "bare-bones editor for Typst files, with a bias for Right-to-Left editing";
     homepage = "https://github.com/IgKh/katvan";
