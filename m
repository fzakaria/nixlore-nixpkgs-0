From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pianobar: 2022.04.01-unstable-2024-08-16 -> 2024.12.21
Date: Thu, 13 Nov 2025 15:08:34 +0000
Message-ID: <461275.patch.bfe1a45c303c@nixpkgs.nixlore.dev>
In-Reply-To: <461275@nixpkgs.nixlore.dev>
References: <461275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461275/commits/bfe1a45c303c7d5538a2fa90b89788161ca0d37d
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PromyLOPh/pianobar/compare/41ac06c8585dc535c4b1737b4c2943bb3fe7beb0...refs/tags/2024.12.21
https://github.com/PromyLOPh/pianobar/raw/refs/tags/2024.12.21/ChangeLog
---
 pkgs/by-name/pi/pianobar/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pi/pianobar/package.nix b/pkgs/by-name/pi/pianobar/package.nix
index cb1ad273571c..3f4671250595 100644
--- a/pkgs/by-name/pi/pianobar/package.nix
+++ b/pkgs/by-name/pi/pianobar/package.nix
@@ -10,15 +10,15 @@
   curl,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pianobar";
-  version = "2022.04.01-unstable-2024-08-16";
+  version = "2024.12.21";
 
   src = fetchFromGitHub {
     owner = "PromyLOPh";
     repo = "pianobar";
-    rev = "41ac06c8585dc535c4b1737b4c2943bb3fe7beb0";
-    hash = "sha256-5LTZ6J9bvfsnpD/bGuojekutFVdH9feWLF+nLFvkeOA=";
+    tag = finalAttrs.version;
+    hash = "sha256-efmzc37Z6fjEOSzc29mowlaq3qEhyy3ta/gWMpuDJ+w=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -35,11 +35,12 @@ stdenv.mkDerivation {
   CC = "gcc";
   CFLAGS = "-std=c99";
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/PromyLOPh/pianobar/raw/${finalAttrs.src.rev}/ChangeLog";
     description = "Console front-end for Pandora.com";
     homepage = "https://6xq.net/pianobar/";
-    platforms = platforms.unix;
-    license = licenses.mit; # expat version
+    platforms = lib.platforms.unix;
+    license = lib.licenses.mit; # expat version
     mainProgram = "pianobar";
   };
-}
+})
