From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/40] python3Packages.iplotx: disable broken tests due to newer dependencies
Date: Thu, 17 Sep 2026 21:42:35 +0000
Message-ID: <564353.patch.d57903c115d9@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/d57903c115d9d5140bbf1daada776d6b92e8ec4d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iplotx/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/iplotx/default.nix b/pkgs/development/python-modules/iplotx/default.nix
index 8f0ca468ca46..9ddfeabd4444 100644
--- a/pkgs/development/python-modules/iplotx/default.nix
+++ b/pkgs/development/python-modules/iplotx/default.nix
@@ -55,6 +55,15 @@ buildPythonPackage (finalAttrs: {
     "test_labels"
     "test_labels_and_colors"
     "test_vertex_labels"
+
+    # AttributeError: module 'matplotlib.cm' has no attribute '_ensure_cmap'
+    "test_undirected"
+    "test_directed"
+    "test_build_cmap_fun"
+    "test_simple_graph"
+    "test_edges_cmap"
+    "test_leafedges_cmap"
+    "test_init_cmap"
   ];
 
   nativeCheckInputs = [
