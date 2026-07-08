From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] jrl-cmakemodules-scripts: init at v2.1.0
Date: Wed, 08 Jul 2026 09:35:25 +0000
Message-ID: <539525.patch.20150a6a619d@nixpkgs.nixlore.dev>
In-Reply-To: <539525@nixpkgs.nixlore.dev>
References: <539525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539525/commits/20150a6a619d3ee4231a5f748c531ec5e9874595
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jr/jrl-cmakemodules-scripts/package.nix   | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix

diff --git a/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix b/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix
new file mode 100644
index 000000000000..2bce816b5831
--- /dev/null
+++ b/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix
@@ -0,0 +1,35 @@
+{
+  jrl-cmakemodules,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  inherit (jrl-cmakemodules) version src;
+
+  pname = "jrl-cmakemodules-scripts";
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/v2/scripts";
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [
+    python3Packages.cmake-parser
+    python3Packages.packaging
+    python3Packages.rich
+    python3Packages.ruamel-yaml
+    python3Packages.tomlkit
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytest-mock
+    python3Packages.pytestCheckHook
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = jrl-cmakemodules.meta // {
+    description = "Release scripting tools for JRL CMake modules";
+    mainProgram = "jrl-release";
+  };
+})
