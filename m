From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] programmer-calculator: switch to finalAttrs and modernize hash
Date: Sat, 17 Jan 2026 19:39:15 +0000
Message-ID: <481132.patch.f04e2853fb0b@nixpkgs.nixlore.dev>
In-Reply-To: <481132@nixpkgs.nixlore.dev>
References: <481132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481132/commits/f04e2853fb0b8fd54e397ab44816d560f98b2220
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- wrap mkDerivation in (finalAttrs:
- replace sha256 = with hash =
- update changelog URL to use finalAttrs.version
---
 pkgs/by-name/pr/programmer-calculator/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/programmer-calculator/package.nix b/pkgs/by-name/pr/programmer-calculator/package.nix
index aa973bdf5472..10bfc9e6371c 100644
--- a/pkgs/by-name/pr/programmer-calculator/package.nix
+++ b/pkgs/by-name/pr/programmer-calculator/package.nix
@@ -5,7 +5,7 @@
   ncurses,
 }:
 
-gccStdenv.mkDerivation rec {
+gccStdenv.mkDerivation (finalAttrs: {
   pname = "programmer-calculator";
   version = "3.0-unstable-2025-11-06";
 
@@ -13,7 +13,7 @@ gccStdenv.mkDerivation rec {
     owner = "alt-romes";
     repo = "programmer-calculator";
     rev = "153272c50b2491ddf25dfbfcf228a08a3b3ace69";
-    sha256 = "sha256-24OYG3tVxcc/1i9HRrzW/jPY41KnKkugLziWnG1wQIw=";
+    hash = "sha256-24OYG3tVxcc/1i9HRrzW/jPY41KnKkugLziWnG1wQIw=";
   };
 
   buildInputs = [ ncurses ];
@@ -32,9 +32,9 @@ gccStdenv.mkDerivation rec {
       representations, sizes, and overall close to the bits
     '';
     homepage = "https://alt-romes.github.io/programmer-calculator";
-    changelog = "https://github.com/alt-romes/programmer-calculator/releases/tag/v${lib.versions.majorMinor version}";
+    changelog = "https://github.com/alt-romes/programmer-calculator/releases/tag/v${lib.versions.majorMinor finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ cjab ];
     platforms = lib.platforms.all;
   };
-}
+})
