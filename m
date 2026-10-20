From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.waymax: fix build
Date: Tue, 20 Oct 2026 14:29:54 +0000
Message-ID: <576430.patch.affcb7df7d90@nixpkgs.nixlore.dev>
In-Reply-To: <576430@nixpkgs.nixlore.dev>
References: <576430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576430/commits/affcb7df7d90afcfb78fcab2de193576a1949951
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/waymax/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/waymax/default.nix b/pkgs/development/python-modules/waymax/default.nix
index 6854193d72d1..884a07efbb70 100644
--- a/pkgs/development/python-modules/waymax/default.nix
+++ b/pkgs/development/python-modules/waymax/default.nix
@@ -38,6 +38,18 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-vS0ZxLPKcjRzu5QaFApOVYNO5LBNQjop8wzmdEVdMC8=";
   };
 
+  # jax>=0.12 no longer supports 2D vectors in jnp.cross
+  # ValueError: Dimension must be 3 for cross product
+  postPatch = ''
+    substituteInPlace waymax/metrics/roadgraph.py \
+      --replace-fail \
+        "jnp.cross(points_to_edge, nearest_vector_xys)" \
+        "(points_to_edge[..., 0] * nearest_vector_xys[..., 1] - points_to_edge[..., 1] * nearest_vector_xys[..., 0])" \
+      --replace-fail \
+        "jnp.cross(points_to_edge, prior_vector_xys)" \
+        "(points_to_edge[..., 0] * prior_vector_xys[..., 1] - points_to_edge[..., 1] * prior_vector_xys[..., 0])"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
