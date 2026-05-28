From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.lookyloo-models: init at 0.2.7
Date: Thu, 28 May 2026 20:07:08 +0000
Message-ID: <525330.patch.bf9e5faf50a8@nixpkgs.nixlore.dev>
In-Reply-To: <525330@nixpkgs.nixlore.dev>
References: <525330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525330/commits/bf9e5faf50a828a685095e758519a61b1f78259f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set of models representing data passed around across the toolchain

https://github.com/Lookyloo/lookyloo-models
---
 .../lookyloo-models/default.nix               | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/lookyloo-models/default.nix

diff --git a/pkgs/development/python-modules/lookyloo-models/default.nix b/pkgs/development/python-modules/lookyloo-models/default.nix
new file mode 100644
index 000000000000..1451084972e7
--- /dev/null
+++ b/pkgs/development/python-modules/lookyloo-models/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+  dateparser,
+  orjson,
+  pydantic,
+  ua-parser,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "lookyloo-models";
+  version = "0.2.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Lookyloo";
+    repo = "lookyloo-models";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iIeC7+RBITENUpTM0PuHG8fPtWoEUoq4+40XqwvCVvc=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.11,<0.12" "uv_build"
+  '';
+
+  pythonRelaxDeps = [ "pydantic" ];
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    dateparser
+    orjson
+    pydantic
+    ua-parser
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "lookyloo_models" ];
+
+  meta = {
+    description = "Set of models representing data passed around across the toolchain";
+    homepage = "https://github.com/Lookyloo/lookyloo-models";
+    # https://github.com/Lookyloo/lookyloo-models/issues/2
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a383a1dd9650..981690e3b778 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9444,6 +9444,8 @@ self: super: with self; {
 
   london-tube-status = callPackage ../development/python-modules/london-tube-status { };
 
+  lookyloo-models = callPackage ../development/python-modules/lookyloo-models { };
+
   loompy = callPackage ../development/python-modules/loompy { };
 
   looptime = callPackage ../development/python-modules/looptime { };
