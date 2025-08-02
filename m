From: "Ayush Pramanik" <ayushpramanik399@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add with import at top of file
Date: Sat, 02 Aug 2025 02:39:31 +0000
Message-ID: <430270.patch.cd756595c9da@nixpkgs.nixlore.dev>
In-Reply-To: <430270@nixpkgs.nixlore.dev>
References: <430270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430270/commits/cd756595c9da20d308af11114c0e4b3563bc54d4
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/addons/review-heatmap/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/anki/addons/review-heatmap/default.nix b/pkgs/games/anki/addons/review-heatmap/default.nix
index 1e2003b8345e..3c781c83cf88 100644
--- a/pkgs/games/anki/addons/review-heatmap/default.nix
+++ b/pkgs/games/anki/addons/review-heatmap/default.nix
@@ -1,9 +1,4 @@
-{
-  lib,
-  anki-utils,
-  fetchFromGitHub,
-  nix-update-script,
-}:
+with import <nixpkgs> {};
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "review-heatmap";
   version = "0-unstable-2025-8-1";
@@ -20,6 +15,6 @@ anki-utils.buildAnkiAddon (finalAttrs: {
     description = "Add a heatmap graph to Anki to visulaize your past and future card-review activity";
     homepage = "https://github.com/glutanimate/review-heatmap";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ junestepp ];
+    maintainers = with lib.maintainers; [ dastarruer ];
   };
 })
