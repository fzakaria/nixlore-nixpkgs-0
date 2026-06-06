From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cataclysm-dda: cleanup
Date: Sat, 06 Jun 2026 19:33:40 +0000
Message-ID: <528919.patch.d64f78f49ccf@nixpkgs.nixlore.dev>
In-Reply-To: <528919@nixpkgs.nixlore.dev>
References: <528919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528919/commits/d64f78f49ccfabd5443d7fd9875d072ce5d40bf6
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/stable.nix | 38 +++++++++++++++++------------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/stable.nix b/pkgs/games/cataclysm-dda/stable.nix
index 0bd4de5301cc..a80e2de8a1ca 100644
--- a/pkgs/games/cataclysm-dda/stable.nix
+++ b/pkgs/games/cataclysm-dda/stable.nix
@@ -1,10 +1,7 @@
 {
-  lib,
   callPackage,
   fetchFromGitHub,
-  fetchpatch,
   pkgs,
-  wrapCDDA,
   attachPkgs,
   tiles ? true,
   debug ? false,
@@ -16,20 +13,31 @@ let
     inherit tiles debug useXdgDir;
   };
 
-  self = common.overrideAttrs (common: rec {
-    version = "0.I";
+  self = common.overrideAttrs (
+    finalAttrs: common: {
+      version = "0.I";
 
-    src = fetchFromGitHub {
-      owner = "CleverRaven";
-      repo = "Cataclysm-DDA";
-      tag = "${version}";
-      hash = "sha256-nzHqN6WjhuR1IoJ50XryI3B1fUQPepzGMaDJzudUaVI=";
-    };
+      src = fetchFromGitHub {
+        owner = "CleverRaven";
+        repo = "Cataclysm-DDA";
+        tag = "${finalAttrs.version}";
+        hash = "sha256-nzHqN6WjhuR1IoJ50XryI3B1fUQPepzGMaDJzudUaVI=";
+      };
 
-    meta = common.meta // {
-      changelog = "https://github.com/CleverRaven/Cataclysm-DDA/blob/${version}/data/changelog.txt";
-    };
-  });
+      meta = {
+        inherit (common.meta)
+          description
+          mainProgram
+          longDescription
+          homepage
+          license
+          maintainers
+          platforms
+          ;
+        changelog = "https://github.com/CleverRaven/Cataclysm-DDA/blob/${finalAttrs.version}/data/changelog.txt";
+      };
+    }
+  );
 in
 
 attachPkgs pkgs self
