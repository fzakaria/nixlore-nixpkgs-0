From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nnd: use the default rustPlatform, fix static build
Date: Wed, 18 Nov 2026 13:03:30 +0000
Message-ID: <589914.patch.9e9330a2a6bf@nixpkgs.nixlore.dev>
In-Reply-To: <589914@nixpkgs.nixlore.dev>
References: <589914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589914/commits/9e9330a2a6bfdf054bab91c3858b3462839956c2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross Smyth <18294397+RossSmyth@users.noreply.github.com>
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/nn/nnd/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nn/nnd/package.nix b/pkgs/by-name/nn/nnd/package.nix
index 1968a3dc8343..03ba09531fb0 100644
--- a/pkgs/by-name/nn/nnd/package.nix
+++ b/pkgs/by-name/nn/nnd/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
-  pkgsCross,
+  rustPlatform,
+  pkgsStatic,
+  rust-jemalloc-sys,
 }:
-let
-  inherit (pkgsCross.musl64) rustPlatform;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nnd";
   version = "0.80";
@@ -19,6 +19,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-p3BbXKrTo3ggNGXorVwhANcm6NRzik69jHwn7cM5S1s=";
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isStatic [
+    rust-jemalloc-sys
+  ];
+
+  passthru.tests.static = pkgsStatic.nnd;
+
   meta = {
     description = "Debugger for Linux";
     homepage = "https://github.com/al13n321/nnd/tree/main";
