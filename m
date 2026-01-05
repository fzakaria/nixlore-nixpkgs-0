From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Package.jaxtyping: flatten structure
Date: Mon, 05 Jan 2026 11:12:24 +0000
Message-ID: <477110.patch.56534f595e43@nixpkgs.nixlore.dev>
In-Reply-To: <477110@nixpkgs.nixlore.dev>
References: <477110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477110/commits/56534f595e437f3f4723f92b2424838670ae1250
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jaxtyping/default.nix      | 86 +++++++++----------
 1 file changed, 43 insertions(+), 43 deletions(-)

diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
index d3730fd2b7d6..68bce01a2803 100644
--- a/pkgs/development/python-modules/jaxtyping/default.nix
+++ b/pkgs/development/python-modules/jaxtyping/default.nix
@@ -18,58 +18,58 @@
   pytestCheckHook,
   tensorflow,
   torch,
+
+  # passthru
+  jaxtyping,
 }:
 
-let
-  self = buildPythonPackage rec {
-    pname = "jaxtyping";
-    version = "0.3.5";
-    pyproject = true;
+buildPythonPackage rec {
+  pname = "jaxtyping";
+  version = "0.3.5";
+  pyproject = true;
 
-    src = fetchFromGitHub {
-      owner = "google";
-      repo = "jaxtyping";
-      tag = "v${version}";
-      hash = "sha256-0Vt6UD1xQkwve6yDVi5XQCoJ/IsJWHCkGesj66myQq4=";
-    };
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "jaxtyping";
+    tag = "v${version}";
+    hash = "sha256-0Vt6UD1xQkwve6yDVi5XQCoJ/IsJWHCkGesj66myQq4=";
+  };
 
-    build-system = [ hatchling ];
+  build-system = [ hatchling ];
 
-    dependencies = [
-      wadler-lindig
-    ];
+  dependencies = [
+    wadler-lindig
+  ];
 
-    pythonImportsCheck = [ "jaxtyping" ];
+  pythonImportsCheck = [ "jaxtyping" ];
 
-    nativeCheckInputs = [
-      cloudpickle
-      equinox
-      ipython
-      jax
-      jaxlib
-      pytestCheckHook
-      tensorflow
-      torch
-    ];
+  nativeCheckInputs = [
+    cloudpickle
+    equinox
+    ipython
+    jax
+    jaxlib
+    pytestCheckHook
+    tensorflow
+    torch
+  ];
 
-    doCheck = false;
+  doCheck = false;
 
-    # Enable tests via passthru to avoid cyclic dependency with equinox.
-    passthru.tests = {
-      check = self.overridePythonAttrs {
-        # We disable tests because they complain about the version of typeguard being too new.
-        doCheck = false;
-        catchConflicts = false;
-      };
+  # Enable tests via passthru to avoid cyclic dependency with equinox.
+  passthru.tests = {
+    check = jaxtyping.overridePythonAttrs {
+      # We disable tests because they complain about the version of typeguard being too new.
+      doCheck = false;
+      catchConflicts = false;
     };
+  };
 
-    meta = {
-      description = "Type annotations and runtime checking for JAX arrays and PyTrees";
-      homepage = "https://github.com/google/jaxtyping";
-      changelog = "https://github.com/patrick-kidger/jaxtyping/releases/tag/v${version}";
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [ GaetanLepage ];
-    };
+  meta = {
+    description = "Type annotations and runtime checking for JAX arrays and PyTrees";
+    homepage = "https://github.com/google/jaxtyping";
+    changelog = "https://github.com/patrick-kidger/jaxtyping/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-in
-self
+}
