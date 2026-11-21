From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tofi: 0.9.1 -> 0.9.1-unstable-2024-12-30
Date: Sat, 21 Nov 2026 18:58:17 +0000
Message-ID: <591419.patch.5cf1625168dc@nixpkgs.nixlore.dev>
In-Reply-To: <591419@nixpkgs.nixlore.dev>
References: <591419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591419/commits/5cf1625168dce9f2498e081b2f1d5d7a1a5507d1
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/to/tofi/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/to/tofi/package.nix b/pkgs/by-name/to/tofi/package.nix
index 1f4cf05f3fae..ad9f0d165361 100644
--- a/pkgs/by-name/to/tofi/package.nix
+++ b/pkgs/by-name/to/tofi/package.nix
@@ -14,17 +14,18 @@
   pango,
   wayland,
   libxkbcommon,
+  unstableGitUpdater,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "tofi";
-  version = "0.9.1";
+  version = "0.9.1-unstable-2024-12-30";
 
   src = fetchFromGitHub {
     owner = "philj56";
     repo = "tofi";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-lokp6Zmdt7WuAyuRnHBkKD4ydbNiQY7pEVY97Z62U90=";
+    rev = "1eb6137572ab6c257ab6ab851d5d742167c18120";
+    hash = "sha256-OD56rwDrXgb5pg85sT5v+zl9A1/sfn77PBSG4gT76bE=";
   };
 
   depsBuildBuild = [ pkg-config ];
@@ -45,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
   ];
 
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
+
   meta = {
     description = "Tiny dynamic menu for Wayland";
     homepage = "https://github.com/philj56/tofi";
@@ -53,4 +56,4 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     mainProgram = "tofi";
   };
-})
+}
