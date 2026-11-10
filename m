From: "Callum Wong" <mail@callumwong.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapfast: fix build with system openssl and sqlcipher
Date: Tue, 10 Nov 2026 03:03:10 +0000
Message-ID: <585883.patch.eb481babc867@nixpkgs.nixlore.dev>
In-Reply-To: <585883@nixpkgs.nixlore.dev>
References: <585883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585883/commits/eb481babc867cffde684cba29344fa1ce9d46f62
X-GitHub-Login: wongcallum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/za/zapfast/package.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/za/zapfast/package.nix b/pkgs/by-name/za/zapfast/package.nix
index cc2682bd55f2..189b611ca9c9 100644
--- a/pkgs/by-name/za/zapfast/package.nix
+++ b/pkgs/by-name/za/zapfast/package.nix
@@ -5,11 +5,12 @@
   fetchFromGitHub,
   pkg-config,
   cmake,
-  perl,
   makeWrapper,
   icnsify,
   nix-update-script,
   rcodesign,
+  openssl,
+  sqlcipher,
   alsa-lib,
   pipewire,
   libGL,
@@ -52,7 +53,6 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     pkg-config
     cmake
-    perl
     rustPlatform.bindgenHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ]
@@ -61,14 +61,17 @@ rustPlatform.buildRustPackage rec {
     icnsify
   ];
 
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-      pipewire
-      libGL
-      libx11
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
+  buildInputs = [
+    openssl
+    sqlcipher
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    pipewire
+    libGL
+    libx11
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
 
   env.ZAPFAST_TEST_RTL_FONT = "${liberation_ttf}/share/fonts/truetype/LiberationSans-Regular.ttf";
 
