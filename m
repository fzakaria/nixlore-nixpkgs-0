From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauon: 12.1.0 -> 13.0.0
Date: Sat, 10 Oct 2026 17:27:26 +0000
Message-ID: <572555.patch.de03fe8ded21@nixpkgs.nixlore.dev>
In-Reply-To: <572555@nixpkgs.nixlore.dev>
References: <572555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572555/commits/de03fe8ded2173d6e972416a3b73b8bfbf984231
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picard is no longer opened for audio fingerprinting and tag discovery.
Instead, the new chromaprint library is used (if detected at runtime).
---
 pkgs/by-name/ta/tauon/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index 8c1f1a2316e1..69aab694f0c3 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   python3Packages,
   gobject-introspection,
+  chromaprint,
   flac,
   game-music-emu,
   gtk3,
@@ -28,12 +29,12 @@
   withDiscordRPC ? true,
 }:
 let
-  version = "12.1.0";
+  version = "13.0.0";
   src = fetchFromGitHub {
     owner = "Taiko2k";
     repo = "Tauon";
     tag = "v${version}";
-    hash = "sha256-Fy7NGZOUsrqgaIXUHqoNgK3A2OxnbFwJZfJDERsP6KA=";
+    hash = "sha256-Mr+MLr8wFW0OSP3wmuPer5cQFJSVHvb/QMUdCyd1UiA=";
   };
 
   lrclib-solver = rustPlatform.buildRustPackage {
@@ -143,6 +144,7 @@ python3Packages.buildPythonApplication {
     "--prefix LD_LIBRARY_PATH : ${
       lib.makeLibraryPath (
         [
+          chromaprint
           game-music-emu
           libayatana-appindicator
           libopenmpt
