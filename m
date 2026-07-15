From: "Johan Herland" <johan.herland@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gepa: init at 0.1.3
Date: Wed, 15 Jul 2026 09:54:58 +0000
Message-ID: <542175.patch.151e1e250b15@nixpkgs.nixlore.dev>
In-Reply-To: <542175@nixpkgs.nixlore.dev>
References: <542175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542175/commits/151e1e250b152aacefd7f86a32898688faca1c2f
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gepa/default.nix           | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/gepa/default.nix

diff --git a/pkgs/development/python-modules/gepa/default.nix b/pkgs/development/python-modules/gepa/default.nix
new file mode 100644
index 000000000000..c81c06a0ee70
--- /dev/null
+++ b/pkgs/development/python-modules/gepa/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "gepa";
+  version = "0.1.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gepa-ai";
+    repo = "gepa";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9gxOfjiOK1BP+YiAY4SufohMyPaUM5c7jJfJsGnRgSs=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "gepa" ];
+
+  # test suite requires network access
+  doCheck = false;
+
+  meta = {
+    description = "A framework for optimizing textual system components using LLM-based reflection and Pareto-efficient evolutionary search";
+    homepage = "https://github.com/gepa-ai/gepa";
+    changelog = "https://github.com/gepa-ai/gepa/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ jherland ];
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a951003c2f95..2d09c7fd276d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6668,6 +6668,8 @@ self: super: with self; {
 
   geotorch = callPackage ../development/python-modules/geotorch { };
 
+  gepa = callPackage ../development/python-modules/gepa { };
+
   gepetto-gui = toPythonModule (gepetto-viewer.withPlugins [ gepetto-viewer-corba ]);
 
   gepetto-viewer = toPythonModule (pkgs.gepetto-viewer.override { python3Packages = self; });
