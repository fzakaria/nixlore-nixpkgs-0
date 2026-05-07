From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] lib.types: reuse args in v2 merge functions
Date: Thu, 07 May 2026 22:59:04 +0000
Message-ID: <517843.patch.89effed62324@nixpkgs.nixlore.dev>
In-Reply-To: <517843@nixpkgs.nixlore.dev>
References: <517843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517843/commits/89effed62324e5b16350cad1598798397b1d273d
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index b943f2bd5d43..51e8150ba176 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1518,11 +1518,11 @@ rec {
           self: loc: defs:
           (self.v2 { inherit loc defs; }).value;
         v2 =
-          { loc, defs }:
+          { loc, defs }@args:
           let
             t1CheckedAndMerged =
               if t1.merge ? v2 then
-                checkV2MergeCoherence loc t1 (t1.merge.v2 { inherit loc defs; })
+                checkV2MergeCoherence loc t1 (t1.merge.v2 args)
               else
                 {
                   value = t1.merge loc defs;
@@ -1531,7 +1531,7 @@ rec {
                 };
             t2CheckedAndMerged =
               if t2.merge ? v2 then
-                checkV2MergeCoherence loc t2 (t2.merge.v2 { inherit loc defs; })
+                checkV2MergeCoherence loc t2 (t2.merge.v2 args)
               else
                 {
                   value = t2.merge loc defs;
@@ -1688,9 +1688,9 @@ rec {
             self: loc: defs:
             (self.v2 { inherit loc defs; }).value;
           v2 =
-            { loc, defs }:
+            { loc, defs }@args:
             let
-              orig = checkV2MergeCoherence loc elemType (elemType.merge.v2 { inherit loc defs; });
+              orig = checkV2MergeCoherence loc elemType (elemType.merge.v2 args);
               headError' = if orig.headError != null then orig.headError else checkDefsForError check loc defs;
             in
             orig
