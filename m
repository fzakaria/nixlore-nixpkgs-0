From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] warpgate: 0.18.0 -> 0.19.0
Date: Sun, 04 Jan 2026 12:13:16 +0000
Message-ID: <476835.patch.c9f071f24a5b@nixpkgs.nixlore.dev>
In-Reply-To: <476835@nixpkgs.nixlore.dev>
References: <476835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476835/commits/c9f071f24a5b12b3e8a5635a24768f3be187a4ba
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream fixed dependency issue, nodejs v22 still works fine, so removing the fix from npmFlags.
---
 pkgs/by-name/wa/warpgate/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
index 523b9683c006..581f563e04e6 100644
--- a/pkgs/by-name/wa/warpgate/package.nix
+++ b/pkgs/by-name/wa/warpgate/package.nix
@@ -20,9 +20,7 @@ rustPlatform.buildRustPackage (
 
       patches = [ ./web-ui-package-json.patch ];
 
-      npmDepsHash = "sha256-jgsNF93DkEVgPGzdi192HKoSHPYhdrtog28jZvOLK6E=";
-      # Fix peer dependency conflicts with ESLint 9.
-      npmFlags = [ "--legacy-peer-deps" ];
+      npmDepsHash = "sha256-bsVlE0uOJu3JRAn5Hjt2PUhpgJXbQBUKO+6nl0EZkyc=";
 
       nativeBuildInputs = [ openapi-generator-cli ];
 
@@ -37,16 +35,16 @@ rustPlatform.buildRustPackage (
   in
   {
     pname = "warpgate";
-    version = "0.18.0";
+    version = "0.19.0";
 
     src = fetchFromGitHub {
       owner = "warp-tech";
       repo = "warpgate";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-GLY/VGEKB6gFNTbBlbhpmqQZ62pk2wd6JwWwy4Tz0FE=";
+      hash = "sha256-PBDAZDoCFwrO1/zfQwy1MOhDDx4xHHOSvKsIYk2ayM8=";
     };
 
-    cargoHash = "sha256-hwAtj8tTDsYgzuDobMg97wepKKIpohSVClyRiaDd+8w=";
+    cargoHash = "sha256-8m2NznKIME1UywQxmaQm+TJhhro095oU0WM7JxIyMxU=";
 
     patches = [
       (replaceVars ./hardcode-version.patch { inherit (finalAttrs) version; })
