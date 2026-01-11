From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sketchybar-app-font: lua regression patch
Date: Sun, 11 Jan 2026 16:04:45 +0000
Message-ID: <479066.patch.d082d0a0a741@nixpkgs.nixlore.dev>
In-Reply-To: <479066@nixpkgs.nixlore.dev>
References: <479066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479066/commits/d082d0a0a7414fc1708ac3281421585d02c55d94
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/sk/sketchybar-app-font/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/sk/sketchybar-app-font/package.nix b/pkgs/by-name/sk/sketchybar-app-font/package.nix
index aa0ac0ab42ec..4e621946302a 100644
--- a/pkgs/by-name/sk/sketchybar-app-font/package.nix
+++ b/pkgs/by-name/sk/sketchybar-app-font/package.nix
@@ -7,6 +7,7 @@
   stdenvNoCC,
   nodejs,
   nix-update-script,
+  fetchpatch,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sketchybar-app-font";
@@ -51,6 +52,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  patches = [
+    # TODO: remove on next release
+    (fetchpatch {
+      name = "lua-regression-patch";
+      url = "https://github.com/kvndrsslr/sketchybar-app-font/commit/f6735ef0acacc700b84b31b2cc3f430bf0f01f6e.patch";
+      hash = "sha256-Fj3oqRdEvRcM0Bz6E97lN02H+nRx5vonW1p2jcSig7s=";
+    })
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
