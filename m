From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inochi-creator: fix build with ldc 1.42+
Date: Thu, 26 Nov 2026 21:49:25 +0000
Message-ID: <593870.patch.3ebb18681fdd@nixpkgs.nixlore.dev>
In-Reply-To: <593870@nixpkgs.nixlore.dev>
References: <593870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593870/commits/3ebb18681fdd1a9af35402f01426896f569554da
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 48821975b02e109b6df389c42fa10564533dbe46)
---
 .../inochi2d/creator-fix-ternary-cast.patch   | 64 +++++++++++++++++++
 pkgs/applications/misc/inochi2d/default.nix   |  3 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/applications/misc/inochi2d/creator-fix-ternary-cast.patch

diff --git a/pkgs/applications/misc/inochi2d/creator-fix-ternary-cast.patch b/pkgs/applications/misc/inochi2d/creator-fix-ternary-cast.patch
new file mode 100644
index 000000000000..d0f3e93c32db
--- /dev/null
+++ b/pkgs/applications/misc/inochi2d/creator-fix-ternary-cast.patch
@@ -0,0 +1,64 @@
+diff --git a/source/creator/viewport/common/mesheditor/operations/drawable.d b/source/creator/viewport/common/mesheditor/operations/drawable.d
+index 7af0863..a0283d3 100644
+--- a/source/creator/viewport/common/mesheditor/operations/drawable.d
++++ b/source/creator/viewport/common/mesheditor/operations/drawable.d
+@@ -488,7 +488,10 @@ protected:
+             return;
+         deformation = drawable.deformation.dup;
+         auto param = incArmedParameter();
+-        auto binding = cast(DeformationParameterBinding)(param? param.getBinding(drawable, "deform"): null);
++        DeformationParameterBinding binding = null;
++        if (param) {
++            binding = cast(DeformationParameterBinding)param.getBinding(drawable, "deform");
++        }
+         if (binding is null) {
+             deformation = drawable.deformation.dup;
+             
+diff --git a/source/creator/viewport/common/mesheditor/tools/brush.d b/source/creator/viewport/common/mesheditor/tools/brush.d
+index 5e07411..0d76db9 100644
+--- a/source/creator/viewport/common/mesheditor/tools/brush.d
++++ b/source/creator/viewport/common/mesheditor/tools/brush.d
+@@ -248,7 +248,10 @@ class BrushToolInfo : ToolInfoBase!BrushTool {
+     bool displayToolOptions(bool deformOnly, VertexToolMode toolMode, IncMeshEditorOne[Node] editors) {
+         igPushStyleVar(ImGuiStyleVar.ItemSpacing, ImVec2(0, 0));
+         igPushStyleVar(ImGuiStyleVar.WindowPadding, ImVec2(4, 4));
+-        auto brushTool = cast(BrushTool)(editors.length == 0 ? null: editors.values()[0].getTool());
++        BrushTool brushTool = null;
++        if (editors.length != 0) {
++            brushTool = cast(BrushTool)editors.values()[0].getTool();
++        }
+             igBeginGroup();
+                 if (incButtonColored("", ImVec2(0, 0), (brushTool !is null && !brushTool.getFlow())? ImVec4.init : ImVec4(0.6, 0.6, 0.6, 1))) { // path definition
+                     foreach (e; editors) {
+diff --git a/source/creator/viewport/common/mesheditor/tools/pathdeform.d b/source/creator/viewport/common/mesheditor/tools/pathdeform.d
+index c7c4072..5600183 100644
+--- a/source/creator/viewport/common/mesheditor/tools/pathdeform.d
++++ b/source/creator/viewport/common/mesheditor/tools/pathdeform.d
+@@ -403,7 +403,10 @@ class PathDeformToolInfo : ToolInfoBase!PathDeformTool {
+     bool displayToolOptions(bool deformOnly, VertexToolMode toolMode, IncMeshEditorOne[Node] editors) { 
+         igPushStyleVar(ImGuiStyleVar.ItemSpacing, ImVec2(0, 0));
+         igPushStyleVar(ImGuiStyleVar.WindowPadding, ImVec2(4, 4));
+-        auto deformTool = cast(PathDeformTool)(editors.length == 0 ? null: editors.values()[0].getTool());
++        PathDeformTool deformTool = null;
++        if (editors.length != 0) {
++            deformTool = cast(PathDeformTool)editors.values()[0].getTool();
++        }
+         igBeginGroup();
+             if (incButtonColored("", ImVec2(0, 0), (deformTool !is null && deformTool.mode == PathDeformTool.Mode.Define)? ImVec4.init : ImVec4(0.6, 0.6, 0.6, 1))) { // path definition
+                 foreach (e; editors) {
+diff --git a/source/creator/viewport/common/mesheditor/tools/point.d b/source/creator/viewport/common/mesheditor/tools/point.d
+index c56543a..973b5fa 100644
+--- a/source/creator/viewport/common/mesheditor/tools/point.d
++++ b/source/creator/viewport/common/mesheditor/tools/point.d
+@@ -481,7 +481,10 @@ class PointToolInfo : ToolInfoBase!PointTool {
+         if (deformOnly) {
+ 
+         } else {
+-            auto pointTool = cast(PointTool)(editors.length == 0 ? null: editors.values()[0].getTool());
++            PointTool pointTool = null;
++            if (editors.length != 0) {
++                pointTool = cast(PointTool)editors.values()[0].getTool();
++            }
+             igBeginGroup();
+                 if (incButtonColored("", ImVec2(0, 0), (pointTool !is null && !pointTool.isAutoConnect())? ImVec4.init : ImVec4(0.6, 0.6, 0.6, 1))) {
+                 foreach (e; editors) {
diff --git a/pkgs/applications/misc/inochi2d/default.nix b/pkgs/applications/misc/inochi2d/default.nix
index 2f0cbd505617..8dc59b02ac00 100644
--- a/pkgs/applications/misc/inochi2d/default.nix
+++ b/pkgs/applications/misc/inochi2d/default.nix
@@ -40,6 +40,9 @@ in
       })
       # Change how duplicate locales differentiate themselves (the store paths were too long)
       ./translations.patch
+
+      # fixes built with ldc 1.42+
+      ./creator-fix-ternary-cast.patch
     ];
 
     meta = {
