From: "bas" <github.plated100@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyoxipng: init at 9.1.1
Date: Fri, 19 Dec 2025 15:47:05 +0000
Message-ID: <472425.patch.9ace99a248ad@nixpkgs.nixlore.dev>
In-Reply-To: <472425@nixpkgs.nixlore.dev>
References: <472425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472425/commits/9ace99a248ad969609c1daf97e0e37c8857624f0
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyoxipng/default.nix       | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyoxipng/default.nix

diff --git a/pkgs/development/python-modules/pyoxipng/default.nix b/pkgs/development/python-modules/pyoxipng/default.nix
new file mode 100644
index 000000000000..f696a8a44b1c
--- /dev/null
+++ b/pkgs/development/python-modules/pyoxipng/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pyoxipng";
+  version = "9.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nfrasser";
+    repo = "pyoxipng";
+    tag = "v${version}";
+    hash = "sha256-aVya+0+X2p0VaWCZTxVlVUFFlqkqZ7A2lJjhxiXAgrE=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    hash = "sha256-wMCx6cujqM4q96b1mg4eovKjWmsv0FcaDBCxy0OodmA=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "oxipng" ];
+
+  meta = {
+    description = "Python wrapper for multithreaded PNG optimizer oxipng";
+    homepage = "https://github.com/nfrasser/pyoxipng";
+    changelog = "https://github.com/nfrasser/pyoxipng/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ undefined-landmark ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6d42e091f1e..bc614d98cabf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14110,6 +14110,8 @@ self: super: with self; {
 
   pyoxigraph = callPackage ../development/python-modules/pyoxigraph { };
 
+  pyoxipng = callPackage ../development/python-modules/pyoxipng { };
+
   pypager = callPackage ../development/python-modules/pypager { };
 
   pypalazzetti = callPackage ../development/python-modules/pypalazzetti { };
