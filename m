From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plausible: Fix RiscV cross-compile
Date: Tue, 30 Sep 2025 15:05:56 +0000
Message-ID: <447495.patch.24c7e1f96053@nixpkgs.nixlore.dev>
In-Reply-To: <447495@nixpkgs.nixlore.dev>
References: <447495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447495/commits/24c7e1f96053b25e95198e6cc8a3a41f8031b110
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plausible/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plausible/package.nix b/pkgs/by-name/pl/plausible/package.nix
index 9313ae32117a..b1acaae50a50 100644
--- a/pkgs/by-name/pl/plausible/package.nix
+++ b/pkgs/by-name/pl/plausible/package.nix
@@ -12,6 +12,7 @@
   brotli,
   tailwindcss_3,
   esbuild,
+  buildPackages,
 }:
 
 let
@@ -158,8 +159,10 @@ beamPackages.mixRelease rec {
     cp --no-preserve=mode -r ${assets} assets
     cp -r ${tracker} tracker
 
+    # Fix cross-compilation with buildPackages
+    # since tailwindcss_3 is not available for RiscV
     cat >> config/config.exs <<EOF
-    config :tailwind, path: "${lib.getExe tailwindcss_3}"
+    config :tailwind, path: "${lib.getExe buildPackages.tailwindcss_3}"
     config :esbuild, path: "${lib.getExe esbuild}"
     EOF
   '';
