From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] atkinson-hyperlegible-{next,mono}: use installFonts hook
Date: Mon, 02 Mar 2026 01:48:00 +0000
Message-ID: <495675.patch.11698393d895@nixpkgs.nixlore.dev>
In-Reply-To: <495675@nixpkgs.nixlore.dev>
References: <495675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495675/commits/11698393d89584eb24686f29fcd5f0338ac7f0ae
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix | 8 ++++----
 pkgs/by-name/at/atkinson-hyperlegible-next/package.nix | 8 ++++----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix b/pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix
index ac492f1dee9f..e8992b04834e 100644
--- a/pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix
+++ b/pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -15,14 +16,13 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-V0zWbNYT3RGO9vjX+GHfO38ywMozcZVJkBZH+8G5sC0=";
   };
 
+  nativeBuildInputs = [ installFonts ];
+
   dontBuild = true;
 
+  # default installPhase invokes python, but we still want the font hook to run
   installPhase = ''
     runHook preInstall
-
-    install -Dm644 -t $out/share/fonts/opentype fonts/otf/*
-    install -Dm644 -t $out/share/fonts/variable fonts/variable/*
-
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix b/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix
index 639b4d5040da..008735231ebc 100644
--- a/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix
+++ b/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -17,12 +18,11 @@ stdenvNoCC.mkDerivation {
 
   dontBuild = true;
 
+  nativeBuildInputs = [ installFonts ];
+
+  # default installPhase invokes python, but we still want the font hook to run
   installPhase = ''
     runHook preInstall
-
-    install -Dm644 -t $out/share/fonts/opentype fonts/otf/*
-    install -Dm644 -t $out/share/fonts/variable fonts/variable/*
-
     runHook postInstall
   '';
 
