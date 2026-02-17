From: "MrTipson" <mr@tipson.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] python3Packages.jsf: init at 0.11.4
Date: Tue, 17 Feb 2026 11:57:10 +0000
Message-ID: <491371.patch.eca08f981ecd@nixpkgs.nixlore.dev>
In-Reply-To: <491371@nixpkgs.nixlore.dev>
References: <491371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491371/commits/eca08f981ecd7e9d33284e1137df98c3b8be342b
X-GitHub-Login: MrTipson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsf/default.nix            | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/jsf/default.nix

diff --git a/pkgs/development/python-modules/jsf/default.nix b/pkgs/development/python-modules/jsf/default.nix
new file mode 100644
index 000000000000..1d65920deb3b
--- /dev/null
+++ b/pkgs/development/python-modules/jsf/default.nix
@@ -0,0 +1,75 @@
+{
+  buildPythonPackage,
+  drf-jwt,
+  faker,
+  fetchFromGitHub,
+  jsonschema,
+  lib,
+  mypy,
+  nix-update-script,
+  pydantic,
+  pytestCheckHook,
+  requests,
+  rstr,
+  setuptools,
+  smart-open,
+  typer-slim,
+}:
+
+buildPythonPackage rec {
+  pname = "jsf";
+  version = "0.11.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ghandic";
+    repo = "jsf";
+    tag = "v${version}";
+    hash = "sha256-sjINQpvu25wezR0vGpVMLWLMMYnxGkI/u1a2lny4b7o=";
+  };
+
+  build-system = [ mypy ];
+
+  dependencies = [
+    faker
+    jsonschema
+    pydantic
+    rstr
+    setuptools
+    smart-open
+  ];
+
+  nativeCheckInputs = [
+    drf-jwt
+    pytestCheckHook
+    requests
+    typer-slim
+  ];
+
+  # switch to pantsbuild if it becomes available
+  prePatch = ''
+        cat >> pyproject.toml << EOF
+    [project]
+      name = "jsf"
+      version = "${version}"
+    [tool.setuptools.packages]
+      find = {}
+    EOF
+  '';
+
+  disabledTests = [
+    # require online connection
+    "test_fake_string_content_type"
+    "test_external_ref"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Creates fake JSON files from a JSON schema";
+    homepage = "https://github.com/ghandic/jsf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mrtipson ];
+    changelog = "https://github.com/ghandic/jsf/releases/tag/${src.tag}";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c274e08ace7a..248861fdf8b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7824,6 +7824,8 @@ self: super: with self; {
 
   jschon = callPackage ../development/python-modules/jschon { };
 
+  jsf = callPackage ../development/python-modules/jsf { };
+
   jsmin = callPackage ../development/python-modules/jsmin { };
 
   json-api-doc = callPackage ../development/python-modules/json-api-doc { };
