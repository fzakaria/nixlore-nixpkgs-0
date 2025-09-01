From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/modules: Dedup freeformType context
Date: Mon, 01 Sep 2025 13:35:25 +0000
Message-ID: <439189.patch.d88f821db51e@nixpkgs.nixlore.dev>
In-Reply-To: <439189@nixpkgs.nixlore.dev>
References: <439189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439189/commits/d88f821db51ebc3a70766f292df5501952b88394
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way we avoid blasting users with a ton of useless context many times in the
same eval.
---
 lib/modules.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 800eb34b1fa6..9236abbe87b8 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1,3 +1,16 @@
+# This `let` must be top level
+let
+  warn = builtins.warn or builtins.trace;
+
+  # Only emitted once (per evaluator instance, per Nixpkgs source version)
+  freeformBadTypeContext = warn ''
+    freeformType does not pass type check: This module evaluation contains one or more instances of a problem with freeformType. If you are not the maintainer of any module, ignore these messages about freeformType.
+    The module system's `freeformType` is matched to a whole attribute set, but due to a bug, some types were *not* checked if they were assigned directly as the `freeformType`, notably types derived from `either`.
+    This problem can generally be fixed by wrapping it as it should: `freeformType = attrsOf (<the intended value type>);`.
+  '' null;
+
+in
+
 { lib }:
 
 let
@@ -288,7 +301,7 @@ let
               in
               # TODO (after 25.11): make this throw or just use mergedFreeform.checkedAndMerged.value, which throws
               warnIf (mergedFreeform.checkedAndMerged.headError != null)
-                "freeformType at `${showOption prefix}` does not pass type check. If you are the maintainer, please provide the correct type. It probably just needs to be wrapped in attrsOf."
+                (builtins.seq freeformBadTypeContext "freeformType at `${showOption prefix}` does not pass type check; see preceding message.")
                 (
                   # Use valueMeta to silence a warning from `either`, which is a more general but worse duplicate
                   mergedFreeform.checkedAndMerged.valueMeta._deprecatedFreeformTypeValueOverride
