From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.darnit-core: init at 0.1.1
Date: Sun, 11 Oct 2026 22:43:43 +0000
Message-ID: <572996.patch.7bf1a0676a9c@nixpkgs.nixlore.dev>
In-Reply-To: <572996@nixpkgs.nixlore.dev>
References: <572996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572996/commits/7bf1a0676a9c030e03af5ba04029ee972338052c
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/darnit-core/default.nix    | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/darnit-core/default.nix

diff --git a/pkgs/development/python-modules/darnit-core/default.nix b/pkgs/development/python-modules/darnit-core/default.nix
new file mode 100644
index 000000000000..2195b124b87f
--- /dev/null
+++ b/pkgs/development/python-modules/darnit-core/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  anthropic,
+  cel-python,
+  jinja2,
+  mcp,
+  packaging,
+  pydantic,
+  pydantic-ai-slim,
+  pyyaml,
+  ruamel-yaml,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "darnit-core";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "darnitdevorg";
+    repo = "darnit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/K1ryC8fQU+yJDqzGWV0ckAoGOGSjMNXR4GnokJFnWs=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/darnit";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    # pydantic-ai-slim[anthropic]
+    anthropic
+    cel-python
+    jinja2
+    mcp
+    # Imported at runtime but not declared upstream
+    packaging
+    pydantic
+    pydantic-ai-slim
+    pyyaml
+    ruamel-yaml
+  ]
+  ++ pydantic.optional-dependencies.email;
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "darnit" ];
+
+  meta = {
+    description = "Generic compliance audit framework with plugin architecture";
+    homepage = "https://github.com/darnitdevorg/darnit";
+    changelog = "https://github.com/darnitdevorg/darnit/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.skyesoss ];
+    mainProgram = "darnit";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46aabeeefd87..5f52d2baaead 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4033,6 +4033,8 @@ self: super: with self; {
 
   darkdetect = callPackage ../development/python-modules/darkdetect { };
 
+  darnit-core = callPackage ../development/python-modules/darnit-core { };
+
   dartsim = toPythonModule (
     pkgs.dartsim.override {
       pythonSupport = true;
