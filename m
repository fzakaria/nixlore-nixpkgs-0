From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cached-nix-shell: use finalAttrs
Date: Thu, 26 Nov 2026 15:41:29 +0000
Message-ID: <593693.patch.c91d03e20d4e@nixpkgs.nixlore.dev>
In-Reply-To: <593693@nixpkgs.nixlore.dev>
References: <593693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593693/commits/c91d03e20d4e816c2ae8cfde2fbc911636c295f5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cached-nix-shell/package.nix | 25 ++++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ca/cached-nix-shell/package.nix b/pkgs/by-name/ca/cached-nix-shell/package.nix
index 1c3a97c2ec34..5774a121769b 100644
--- a/pkgs/by-name/ca/cached-nix-shell/package.nix
+++ b/pkgs/by-name/ca/cached-nix-shell/package.nix
@@ -6,25 +6,24 @@
   rustPlatform,
 }:
 
-let
-  blake3-src = fetchFromGitHub {
-    owner = "BLAKE3-team";
-    repo = "BLAKE3";
-    tag = "1.5.1";
-    hash = "sha256-STWAnJjKrtb2Xyj6i1ACwxX/gTkQo5jUHilcqcgJYxc=";
-  };
-in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cached-nix-shell";
   version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "xzfc";
     repo = "cached-nix-shell";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-LI/hecqeRg3eCzU2bASJA8VoG4nvrSeHSeaGYn7M/UI=";
   };
 
+  blake3-src = fetchFromGitHub {
+    owner = "BLAKE3-team";
+    repo = "BLAKE3";
+    tag = "1.5.1";
+    hash = "sha256-STWAnJjKrtb2Xyj6i1ACwxX/gTkQo5jUHilcqcgJYxc=";
+  };
+
   cargoHash = "sha256-Rl+PgNr29OAl6P/iUfkuFlQycyeYNmxUIIdigk7PgV4=";
 
   nativeBuildInputs = [
@@ -35,7 +34,7 @@ rustPlatform.buildRustPackage rec {
   # The BLAKE3 C library is intended to be built by the project depending on it
   # rather than as a standalone library.
   # https://github.com/BLAKE3-team/BLAKE3/blob/0.3.1/c/README.md#building
-  env.BLAKE3_CSRC = "${blake3-src}/c";
+  env.BLAKE3_CSRC = "${finalAttrs.blake3-src}/c";
 
   postBuild = ''
     make -f nix/Makefile post-build
@@ -49,7 +48,7 @@ rustPlatform.buildRustPackage rec {
     description = "Instant startup time for nix-shell";
     mainProgram = "cached-nix-shell";
     homepage = "https://github.com/xzfc/cached-nix-shell";
-    changelog = "https://github.com/xzfc/cached-nix-shell/releases/tag/v${version}";
+    changelog = "https://github.com/xzfc/cached-nix-shell/releases/tag/v${finalAttrs.version}";
     license =
       with lib.licenses;
       OR [
@@ -59,4 +58,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ xzfc ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
