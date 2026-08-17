From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.numpyro: fix build
Date: Mon, 17 Aug 2026 21:13:57 +0000
Message-ID: <553714.patch.fdf9f937739d@nixpkgs.nixlore.dev>
In-Reply-To: <553714@nixpkgs.nixlore.dev>
References: <553714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553714/commits/fdf9f937739d762c2b03a6029bf781fd9fd33d79
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numpyro/default.nix          |  5 +++++
 .../numpyro/jax-0.11-provenance-consts.patch    | 17 +++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/numpyro/jax-0.11-provenance-consts.patch

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index 55e737354728..0c4a4727ae6e 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -41,6 +41,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-4NA1m2N0AZy3ausAZc6+PPw175joGC7WwfZr0Ri0uK8=";
   };
 
+  patches = [
+    # Account for jax 0.11 hoisting tracing-time constants into `jaxpr.invars`
+    ./jax-0.11-provenance-consts.patch
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/numpyro/jax-0.11-provenance-consts.patch b/pkgs/development/python-modules/numpyro/jax-0.11-provenance-consts.patch
new file mode 100644
index 000000000000..692530428917
--- /dev/null
+++ b/pkgs/development/python-modules/numpyro/jax-0.11-provenance-consts.patch
@@ -0,0 +1,17 @@
+diff --git a/numpyro/ops/provenance.py b/numpyro/ops/provenance.py
+index 2f94be0..4ae4a1b 100644
+--- a/numpyro/ops/provenance.py
++++ b/numpyro/ops/provenance.py
+@@ -77,6 +77,12 @@ def eval_provenance(fn, **kwargs):
+         aval_kwargs[n] = jax.tree.map(lambda _: frozenset({n}), v)
+     provenance_inputs, _ = jax.tree.flatten(((), aval_kwargs))
+ 
++    # Since jax 0.11, `trace_to_jaxpr_dynamic` hoists the tracing-time constants into
++    # `jaxpr.invars` (prepended to the actual arguments) instead of `jaxpr.constvars`.
++    # Those constants do not depend on any input, hence an empty provenance.
++    num_consts = len(jaxpr.invars) - len(provenance_inputs)
++    provenance_inputs = [frozenset()] * num_consts + provenance_inputs
++
+     provenance_outputs = track_deps_jaxpr(jaxpr, provenance_inputs)
+     return jax.tree.unflatten(out_tree(), provenance_outputs)
+ 
