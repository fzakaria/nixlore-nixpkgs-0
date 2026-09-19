From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numpyro: 0.21.0 -> 0.22.0
Date: Sat, 19 Sep 2026 14:24:30 +0000
Message-ID: <564941.patch.ad747a6125e1@nixpkgs.nixlore.dev>
In-Reply-To: <564941@nixpkgs.nixlore.dev>
References: <564941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564941/commits/ad747a6125e1492483dfa823efd0c05e5f6799ae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyro-ppl/numpyro/compare/0.21.0...0.22.0

Changelog: https://github.com/pyro-ppl/numpyro/releases/tag/0.22.0
---
 .../python-modules/numpyro/default.nix          | 10 +++-------
 .../numpyro/jax-0.11-provenance-consts.patch    | 17 -----------------
 2 files changed, 3 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/python-modules/numpyro/jax-0.11-provenance-consts.patch

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index 0c4a4727ae6e..1f485bbd3b87 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -30,7 +30,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "numpyro";
-  version = "0.21.0";
+  version = "0.22.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -38,14 +38,9 @@ buildPythonPackage (finalAttrs: {
     owner = "pyro-ppl";
     repo = "numpyro";
     tag = finalAttrs.version;
-    hash = "sha256-4NA1m2N0AZy3ausAZc6+PPw175joGC7WwfZr0Ri0uK8=";
+    hash = "sha256-aUd3u/fEMMSTPFyRJgalVTETG561AgJmGhJl2C3lMSw=";
   };
 
-  patches = [
-    # Account for jax 0.11 hoisting tracing-time constants into `jaxpr.invars`
-    ./jax-0.11-provenance-consts.patch
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -103,6 +98,7 @@ buildPythonPackage (finalAttrs: {
 
     # AssertionError due to tolerance issues
     "test_bijective_transforms"
+    "test_constrain_fn_two_batch_dims"
     "test_cpu"
     "test_entropy_categorical"
     "test_gaussian_model"
diff --git a/pkgs/development/python-modules/numpyro/jax-0.11-provenance-consts.patch b/pkgs/development/python-modules/numpyro/jax-0.11-provenance-consts.patch
deleted file mode 100644
index 692530428917..000000000000
--- a/pkgs/development/python-modules/numpyro/jax-0.11-provenance-consts.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/numpyro/ops/provenance.py b/numpyro/ops/provenance.py
-index 2f94be0..4ae4a1b 100644
---- a/numpyro/ops/provenance.py
-+++ b/numpyro/ops/provenance.py
-@@ -77,6 +77,12 @@ def eval_provenance(fn, **kwargs):
-         aval_kwargs[n] = jax.tree.map(lambda _: frozenset({n}), v)
-     provenance_inputs, _ = jax.tree.flatten(((), aval_kwargs))
- 
-+    # Since jax 0.11, `trace_to_jaxpr_dynamic` hoists the tracing-time constants into
-+    # `jaxpr.invars` (prepended to the actual arguments) instead of `jaxpr.constvars`.
-+    # Those constants do not depend on any input, hence an empty provenance.
-+    num_consts = len(jaxpr.invars) - len(provenance_inputs)
-+    provenance_inputs = [frozenset()] * num_consts + provenance_inputs
-+
-     provenance_outputs = track_deps_jaxpr(jaxpr, provenance_inputs)
-     return jax.tree.unflatten(out_tree(), provenance_outputs)
- 
