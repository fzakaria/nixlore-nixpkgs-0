From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hatch-deps-selector: init at 0.1.2
Date: Fri, 05 Dec 2025 18:00:19 +0000
Message-ID: <468187.patch.0e2138914cde@nixpkgs.nixlore.dev>
In-Reply-To: <468187@nixpkgs.nixlore.dev>
References: <468187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468187/commits/0e2138914cdefcb1f7d9ce70ea57c4ceca197e26
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hatch-deps-selector/default.nix           | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/hatch-deps-selector/default.nix

diff --git a/pkgs/development/python-modules/hatch-deps-selector/default.nix b/pkgs/development/python-modules/hatch-deps-selector/default.nix
new file mode 100644
index 000000000000..5d9e42e8a5ea
--- /dev/null
+++ b/pkgs/development/python-modules/hatch-deps-selector/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+}:
+
+buildPythonPackage rec {
+  pname = "hatch-deps-selector";
+  version = "0.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jupyter-book";
+    repo = "hatch-deps-selector";
+    tag = "v${version}";
+    hash = "sha256-AaHVBUDENF3d+yzDt5mvMnfqO+DSYQafMdHNDyEtz2s=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  pythonImportsCheck = [ "hatch_deps_selector" ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Select additional dependencies for pyproject.toml from the environment";
+    homepage = "https://github.com/jupyter-book/hatch-deps-selector";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2261142b1fca..1088b0f44464 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6679,6 +6679,8 @@ self: super: with self; {
 
   hatch-babel = callPackage ../development/python-modules/hatch-babel { };
 
+  hatch-deps-selector = callPackage ../development/python-modules/hatch-deps-selector { };
+
   hatch-docstring-description =
     callPackage ../development/python-modules/hatch-docstring-description
       { };
