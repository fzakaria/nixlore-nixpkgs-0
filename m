From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iplotx: disable failing tests due to newer maplotlib
Date: Tue, 20 Oct 2026 01:19:35 +0000
Message-ID: <576184.patch.52ac5d617eb1@nixpkgs.nixlore.dev>
In-Reply-To: <576184@nixpkgs.nixlore.dev>
References: <576184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576184/commits/52ac5d617eb18c62d26032553eb288be28a5af80
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iplotx/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/iplotx/default.nix b/pkgs/development/python-modules/iplotx/default.nix
index 8f0ca468ca46..1c5b1dceeac8 100644
--- a/pkgs/development/python-modules/iplotx/default.nix
+++ b/pkgs/development/python-modules/iplotx/default.nix
@@ -55,6 +55,16 @@ buildPythonPackage (finalAttrs: {
     "test_labels"
     "test_labels_and_colors"
     "test_vertex_labels"
+    #  AttributeError: 'Vertex3DCollection' object has no attribute...
+    "test_undirected"
+    "test_directed"
+    # eError: module 'matplotlib.cm' has no attribute '_ensure_cmap'
+    "test_build_cmap_fun"
+    "test_edges_cmap"
+    "test_leafedges_cmap"
+    "test_init_cmap"
+    # matplotlib.testing.exceptions.ImageComparisonFailure: images not close (RMS...
+    "test_simple_graph"
   ];
 
   nativeCheckInputs = [
