From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.tibs: init at 2.0.2
Date: Thu, 03 Dec 2026 01:25:38 +0000
Message-ID: <596878.patch.67042b5b2a5b@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/67042b5b2a5bebf42b2e450ea759bd985858299b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tibs/default.nix           | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/tibs/default.nix

diff --git a/pkgs/development/python-modules/tibs/default.nix b/pkgs/development/python-modules/tibs/default.nix
new file mode 100644
index 000000000000..56e599dbac24
--- /dev/null
+++ b/pkgs/development/python-modules/tibs/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo,
+  pkg-config,
+  rustc,
+  zstd,
+  bitarray,
+  build,
+  hypothesis,
+  pyright,
+  pytestCheckHook,
+  pytest-benchmark,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "tibs";
+  version = "2.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "scott-griffiths";
+    repo = "tibs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TXcB+tUYrC3YGoWMbR2ECsyW7anjrg3ozZFYK662cXw=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-/3WpmJ8DZm9t1cUO7pb2D4nsLgpNDleB3aaSxvvtyQI=";
+  };
+
+  build-system = [
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  buildInputs = [
+    zstd
+  ];
+
+  pythonImportsCheck = [ "tibs" ];
+
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    "tests/test_benchmarks.py"
+  ];
+
+  meta = {
+    changelog = "https://github.com/scott-griffiths/tibs/releases/tag/${finalAttrs.src.tag}";
+    description = "Sleek Python library for binary data: fast bit arrays, bitfields and bitsets";
+    homepage = "https://github.com/scott-griffiths/tibs";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c759c0f95b1..715fe3d67262 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21158,6 +21158,10 @@ self: super: with self; {
 
   tianshou = callPackage ../development/python-modules/tianshou { };
 
+  tibs = callPackage ../development/python-modules/tibs {
+    inherit (pkgs) zstd;
+  };
+
   tidalapi = callPackage ../development/python-modules/tidalapi { };
 
   tidyexc = callPackage ../development/python-modules/tidyexc { };
