From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] servo: use system aws-lc, jemalloc, sqlite, and zstd
Date: Tue, 03 Nov 2026 03:26:18 +0000
Message-ID: <582530.patch.e4d65bf7f60c@nixpkgs.nixlore.dev>
In-Reply-To: <582530@nixpkgs.nixlore.dev>
References: <582530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582530/commits/e4d65bf7f60c12c8be472ca7c2503575a8396ead
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries. this fixes the build on
current staging-next.

https://hydra.nixos.org/build/351857464
---
 pkgs/by-name/se/servo/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 9643c7266b00..eb2b805cb34e 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -24,6 +24,7 @@
   yasm,
 
   # runtime deps
+  aws-lc,
   fontconfig,
   freetype,
   gst_all_1,
@@ -39,7 +40,10 @@
   libxcursor,
   libx11,
   libxcb,
+  rust-jemalloc-sys,
+  sqlite,
   zlib,
+  zstd,
 
   # tests
   nixosTests,
@@ -144,6 +148,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     fontconfig
     freetype
     gst_all_1.gstreamer
@@ -154,7 +159,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     harfbuzz
     libunwind
     libGL
+    rust-jemalloc-sys
+    sqlite
     zlib
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     wayland
