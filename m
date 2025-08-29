From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] watchmate: 0.5.2-unstable-2024-08-13 -> 0.5.3
Date: Fri, 29 Aug 2025 13:07:59 +0000
Message-ID: <438255.patch.7ffbb3c4804c@nixpkgs.nixlore.dev>
In-Reply-To: <438255@nixpkgs.nixlore.dev>
References: <438255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438255/commits/7ffbb3c4804ca77863291ddb636b5dcf7a2f5ad9
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchmate/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/wa/watchmate/package.nix b/pkgs/by-name/wa/watchmate/package.nix
index 33bd4534d69b..f7456effc94a 100644
--- a/pkgs/by-name/wa/watchmate/package.nix
+++ b/pkgs/by-name/wa/watchmate/package.nix
@@ -11,21 +11,19 @@
   wrapGAppsHook4,
   glib,
 }:
-let
-  releaseVersion = "0.5.2";
-in
-rustPlatform.buildRustPackage {
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "watchmate";
-  version = "${releaseVersion}-unstable-2024-08-13";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "azymohliad";
     repo = "watchmate";
-    rev = "e05edfae94a1973110c6f40f25133d5979f485ab";
-    hash = "sha256-fHWxn7hFx/9cnLlCHIC6hIJaLd1U3Ii9mJgTJ+Hw63M=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-quEYcJiNPqbQqSfUf8mF2M4bHb7vnW1WzvF5OflubjE=";
   };
 
-  cargoHash = "sha256-9OR0+OIUpDu37BDC1QJ0r4P/T+DtuHIStFfYT/kPXBE=";
+  cargoHash = "sha256-k9nvg5wp95OZDYyRLL7s++fJHjO6r+lZtodJLPev988=";
 
   nativeBuildInputs = [
     pkg-config
@@ -54,9 +52,9 @@ rustPlatform.buildRustPackage {
     description = "PineTime smart watch companion app for Linux phone and desktop";
     mainProgram = "watchmate";
     homepage = "https://github.com/azymohliad/watchmate";
-    changelog = "https://github.com/azymohliad/watchmate/raw/v${releaseVersion}/CHANGELOG.md";
+    changelog = "https://github.com/azymohliad/watchmate/raw/v${finalAttrs.version}/CHANGELOG.md";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ chuangzhu ];
     platforms = platforms.linux;
   };
-}
+})
