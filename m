From: "Timothy S. Jones" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gepa: init at 0.1.1
Date: Mon, 13 Apr 2026 18:53:29 +0000
Message-ID: <509670.patch.0fb4b498a8e1@nixpkgs.nixlore.dev>
In-Reply-To: <509670@nixpkgs.nixlore.dev>
References: <509670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509670/commits/0fb4b498a8e15456c0360bcc64cfc408d5a4a3cc
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gepa/default.nix           | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/gepa/default.nix

diff --git a/pkgs/development/python-modules/gepa/default.nix b/pkgs/development/python-modules/gepa/default.nix
new file mode 100644
index 000000000000..702fbb5ef06a
--- /dev/null
+++ b/pkgs/development/python-modules/gepa/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  cloudpickle,
+  datasets,
+  litellm,
+  mcp,
+  mlflow,
+  tqdm,
+  wandb,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "gepa";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gepa-ai";
+    repo = "gepa";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cmQQWTYNccHdbf+j+0fu1oJOLCL0z3YeBHke1tDjTps=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail 'version="0.1.0"' 'version="${finalAttrs.version}"'
+  '';
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    cloudpickle
+    datasets
+    litellm
+    mcp
+    mlflow
+    tqdm
+    wandb
+  ];
+
+  disabledTests = [
+    # Tests require network access
+    "test_e2e_resume_run"
+    "test_aime_prompt_optimize"
+    "test_callbacks_during_optimization"
+    "test_multiple_callbacks_all_receive_events"
+    "test_partial_callback_implementation"
+    "test_aime_prompt_optimize_with_cache"
+    "test_pareto_frontier_type_with_cache[objective]"
+    "test_pareto_frontier_type_with_cache[hybrid]"
+    "test_pareto_frontier_type_with_cache[instance]"
+    "test_pareto_frontier_type[objective]"
+    "test_pareto_frontier_type[hybrid]"
+    "test_pareto_frontier_type[instance]"
+  ];
+
+  meta = {
+    description = "Framework for optimizing any system with textual parameters against any evaluation metric";
+    homepage = "https://gepa-ai.github.io/gepa/";
+    changelog = "https://github.com/gepa-ai/gepa/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tim-tx ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d4502297be8..fe9b6feb8676 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6192,6 +6192,8 @@ self: super: with self; {
 
   geotorch = callPackage ../development/python-modules/geotorch { };
 
+  gepa = callPackage ../development/python-modules/gepa { };
+
   gepetto-gui = toPythonModule (gepetto-viewer.withPlugins [ gepetto-viewer-corba ]);
 
   gepetto-viewer = toPythonModule (pkgs.gepetto-viewer.override { python3Packages = self; });
