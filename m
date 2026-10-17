From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jellyfin-desktop: 2.0.0 -> 2.0.0-unstable-2026-08-31
Date: Sat, 17 Oct 2026 13:03:23 +0000
Message-ID: <575247.patch.58a4a60f940f@nixpkgs.nixlore.dev>
In-Reply-To: <575247@nixpkgs.nixlore.dev>
References: <575247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575247/commits/58a4a60f940f2dd83c622edd68cb9932809ad476
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v2.0.0 was a ~year-old pre-release that directed people to using
the latest dev builds instead.
---
 pkgs/by-name/je/jellyfin-desktop/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-desktop/package.nix b/pkgs/by-name/je/jellyfin-desktop/package.nix
index 98feef60ab66..b94574183d02 100644
--- a/pkgs/by-name/je/jellyfin-desktop/package.nix
+++ b/pkgs/by-name/je/jellyfin-desktop/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "jellyfin-desktop";
-  version = "2.0.0";
+  version = "2.0.0-unstable-2026-08-31";
 
   src = fetchFromGitHub {
     owner = "jellyfin";
     repo = "jellyfin-desktop";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ITlYOrMS6COx9kDRSBi4wM6mzL/Q2G5X9GbABwDIOe4=";
+    rev = "2cb4a4456fd29b5b62d825ef0e5df93ed6913328";
+    hash = "sha256-EbDTw7Nzq6JTF3YmIBNizDiPJ8wbc1leREfgCbME3Js=";
     fetchSubmodules = true;
   };
   patches = [
@@ -71,7 +71,12 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s "$out/Applications/Jellyfin Desktop.app/Contents/MacOS/Jellyfin Desktop" $out/bin/jellyfin-desktop
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "branch"
+    ];
+  };
 
   meta = {
     homepage = "https://github.com/jellyfin/jellyfin-desktop";
