From: "Ayush Pramanik" <ayushpramanik399@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ankiAddons.review-heatmap: add function arguments
Date: Sat, 02 Aug 2025 02:39:32 +0000
Message-ID: <430270.patch.2e75d35c586f@nixpkgs.nixlore.dev>
In-Reply-To: <430270@nixpkgs.nixlore.dev>
References: <430270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430270/commits/2e75d35c586f7154493f5aab771ec8d3e77d9c94
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows evaluation without using `with import <nixpkgs> {}`.
---
 pkgs/games/anki/addons/review-heatmap/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/anki/addons/review-heatmap/default.nix b/pkgs/games/anki/addons/review-heatmap/default.nix
index 3c781c83cf88..0709cd589f04 100644
--- a/pkgs/games/anki/addons/review-heatmap/default.nix
+++ b/pkgs/games/anki/addons/review-heatmap/default.nix
@@ -1,4 +1,9 @@
-with import <nixpkgs> {};
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "review-heatmap";
   version = "0-unstable-2025-8-1";
@@ -6,15 +11,15 @@ anki-utils.buildAnkiAddon (finalAttrs: {
     owner = "glutanimate";
     repo = "review-heatmap";
     rev = finalAttrs.version;
-    sparseCheckout = [ "src/addon" ];
+    sparseCheckout = ["src/addon"];
     hash = "sha256-28DJq2l9DP8O6OsbNQCZ0pm4S6CQ3Yz0Vfvlj+iQw8Y=";
   };
   sourceRoot = "${finalAttrs.src.name}/src/addon";
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {};
   meta = {
     description = "Add a heatmap graph to Anki to visulaize your past and future card-review activity";
     homepage = "https://github.com/glutanimate/review-heatmap";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ dastarruer ];
+    maintainers = with lib.maintainers; [dastarruer];
   };
 })
