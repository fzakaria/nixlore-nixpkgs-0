From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] stdenv: remove redundant replacement assertions
Date: Sat, 18 Jul 2026 21:46:24 +0000
Message-ID: <543332.patch.0a354bd12ac4@nixpkgs.nixlore.dev>
In-Reply-To: <543332@nixpkgs.nixlore.dev>
References: <543332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543332/commits/0a354bd12ac4eb4813302d5757983818bd3cd730
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stage selection already guarantees matching local platforms before applying replaceStdenv.

Assisted-by: codex with gpt-5.6-sol-high
---
 pkgs/stdenv/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index bc24cd9a198f..5ab72f94b767 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -74,16 +74,10 @@ let
 
   stagesCross = import ./cross (commonArgs // { inherit crossOverlays bootStages; });
 
-  replaceStdenvStage =
-    vanillaPackages:
-    assert crossSystem == localSystem;
-    {
-      inherit config overlays;
-      stdenv =
-        assert vanillaPackages.stdenv.hostPlatform == localSystem;
-        assert vanillaPackages.stdenv.targetPlatform == localSystem;
-        config.replaceStdenv { pkgs = vanillaPackages; };
-    };
+  replaceStdenvStage = vanillaPackages: {
+    inherit config overlays;
+    stdenv = config.replaceStdenv { pkgs = vanillaPackages; };
+  };
 
 in
 if useCrossStdenv then
