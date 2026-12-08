From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv/booter: add stageId
Date: Tue, 08 Dec 2026 19:50:57 +0000
Message-ID: <599551.patch.a06c37ac618f@nixpkgs.nixlore.dev>
In-Reply-To: <599551@nixpkgs.nixlore.dev>
References: <599551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599551/commits/a06c37ac618f873599ca4147dec4dbef10b06868
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces `stageId` as a way to uniquely identify a stage. No guarantees are
made regarding its value, and it should only be used as a key.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/stdenv/booter.nix   | 9 ++++++++-
 pkgs/top-level/stage.nix | 5 ++++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
index 052e01834986..41291cf75cec 100644
--- a/pkgs/stdenv/booter.nix
+++ b/pkgs/stdenv/booter.nix
@@ -87,7 +87,14 @@ let
     # So true by default for only the first element because one
     # 1-indexing. Since we reverse the list, this means this is true
     # for the final stage.
-    { allowCustomOverrides = index == 1; } // (stageFun prevStage)
+    {
+      allowCustomOverrides = index == 1;
+      # Identifies the stage within this boot chain. No guarantees are made
+      # regarding its value, and it should only be used as a unique key to
+      # reliably tell stages apart.
+      stageId = index;
+    }
+    // (stageFun prevStage)
   ) (lib.lists.reverseList stageFuns);
 
   # Adds the stdenv to the arguments, and sticks in it the previous stage for
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index e42a77c8a111..baa16306e365 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -78,6 +78,9 @@ in
   # The configuration attribute set
   config,
 
+  # A key to uniquely identify this stage.
+  stageId,
+
   # A list of overlays (Additional `self: super: { .. }` customization
   # functions) to be fixed together in the produced package set
   overlays,
@@ -138,7 +141,7 @@ let
       pkgs = self.pkgsHostTarget;
       targetPackages = self.pkgsTargetTarget;
 
-      inherit stdenv stdenvNoCC;
+      inherit stdenv stdenvNoCC stageId;
     };
 
   splice = self: super: import ./splice.nix lib self (adjacentPackages != null);
