From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] scrcpy: migrate to finalAttrs
Date: Sat, 24 Jan 2026 17:16:00 +0000
Message-ID: <483404.patch.c078341d14e2@nixpkgs.nixlore.dev>
In-Reply-To: <483404@nixpkgs.nixlore.dev>
References: <483404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483404/commits/c078341d14e2076ef71d11564a4e7a530e9c8d0d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scrcpy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scrcpy/package.nix b/pkgs/by-name/sc/scrcpy/package.nix
index c61ddeb94b7a..c3d79b691ad1 100644
--- a/pkgs/by-name/sc/scrcpy/package.nix
+++ b/pkgs/by-name/sc/scrcpy/package.nix
@@ -24,14 +24,14 @@ let
     hash = "sha256-hYgjjJpaAKpUKQa27H5tVUHZ/7m10PbhvA42XiMDB54=";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "scrcpy";
   inherit version;
 
   src = fetchFromGitHub {
     owner = "Genymobile";
     repo = "scrcpy";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-5yd4YHVJH5+iBN5z0SYdTB0ay6vY4XwM/CCDjbEux74=";
   };
 
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Display and control Android devices over USB or TCP/IP";
     homepage = "https://github.com/Genymobile/scrcpy";
-    changelog = "https://github.com/Genymobile/scrcpy/releases/tag/v${version}";
+    changelog = "https://github.com/Genymobile/scrcpy/releases/tag/v${finalAttrs.version}";
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode # server
@@ -86,4 +86,4 @@ stdenv.mkDerivation rec {
     ];
     mainProgram = "scrcpy";
   };
-}
+})
