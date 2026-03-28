From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybase91: init at 0.2.1
Date: Sat, 28 Mar 2026 22:11:37 +0000
Message-ID: <504513.patch.1ee4845d1cb9@nixpkgs.nixlore.dev>
In-Reply-To: <504513@nixpkgs.nixlore.dev>
References: <504513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504513/commits/1ee4845d1cb9d3b58507969a6302eca57737c3af
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybase91/default.nix       | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybase91/default.nix

diff --git a/pkgs/development/python-modules/pybase91/default.nix b/pkgs/development/python-modules/pybase91/default.nix
new file mode 100644
index 000000000000..881c65edd611
--- /dev/null
+++ b/pkgs/development/python-modules/pybase91/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  rustPlatform,
+  cargo,
+  rustc,
+}:
+
+buildPythonPackage rec {
+  pname = "pybase91";
+  version = "0.2.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "douzebis";
+    repo = "base91";
+    rev = "v${version}";
+    hash = "sha256-S5gWC2SmN5lAjfFGK0z31ZL//pRXQG2qLk3RMnzuiys=";
+  };
+
+  buildAndTestSubdir = "rust/base91";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    pname = "pybase91";
+    inherit version;
+    sourceRoot = "source/rust";
+    hash = "sha256-Xxph31cpLJjHA3EzU0541FM0IIkCTA9HHpWM8IiXHkQ=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  maturinBuildFlags = [
+    "--features"
+    "python"
+  ];
+
+  pythonImportsCheck = [ "pybase91" ];
+
+  meta = {
+    description = "basE91 Python extension (Rust/PyO3)";
+    homepage = "https://github.com/douzebis/base91";
+    changelog = "https://github.com/douzebis/base91/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ douzebis ];
+  };
+}
