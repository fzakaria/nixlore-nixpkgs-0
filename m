From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rapidraw: set updateScript
Date: Fri, 17 Jul 2026 13:57:46 +0000
Message-ID: <542961.patch.62d47f4abba2@nixpkgs.nixlore.dev>
In-Reply-To: <542961@nixpkgs.nixlore.dev>
References: <542961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542961/commits/62d47f4abba26ce0e5eafbe7a8cbf3a8055d9d63
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidraw/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 3f8e490a6578..77c76dc42a38 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -38,6 +38,7 @@
   npmHooks,
   cargo-tauri,
   writableTmpDirAsHomeHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -152,6 +153,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --set ORT_STRATEGY "system"
     '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Blazingly-fast, non-destructive, and GPU-accelerated RAW image editor built with performance in mind";
     homepage = "https://github.com/CyberTimon/RapidRAW";
