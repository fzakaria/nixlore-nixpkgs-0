From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.flash-linear-attention: init at 0.5.0
Date: Sat, 13 Jun 2026 09:29:27 +0000
Message-ID: <531303.patch.603b6b5173e1@nixpkgs.nixlore.dev>
In-Reply-To: <531303@nixpkgs.nixlore.dev>
References: <531303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531303/commits/603b6b5173e13a405a0d4cd0949f4020c1e439d9
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ac3870bf9a78260d60cc0d7d3c2369db75ac228)
---
 .../flash-linear-attention/default.nix        | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/flash-linear-attention/default.nix

diff --git a/pkgs/development/python-modules/flash-linear-attention/default.nix b/pkgs/development/python-modules/flash-linear-attention/default.nix
new file mode 100644
index 000000000000..9cce12efe716
--- /dev/null
+++ b/pkgs/development/python-modules/flash-linear-attention/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  einops,
+  torch,
+  transformers,
+
+  # optional-dependencies
+  causal-conv1d,
+  matplotlib,
+  datasets,
+  pytest,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flash-linear-attention";
+  version = "0.5.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "fla-org";
+    repo = "flash-linear-attention";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g66yGHaBwEyjb+of76tKTtV/7as/2xQuqcjbGs4E3rU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    einops
+    torch
+    transformers
+  ];
+
+  optional-dependencies = {
+    # tilelang = [ tilelang ];
+    conv1d = [ causal-conv1d ];
+    benchmark = [
+      matplotlib
+      datasets
+    ];
+    test = [ pytest ];
+  };
+
+  # Tests require a GPU
+  doCheck = false;
+
+  pythonImportsCheck = [ "fla" ];
+
+  meta = {
+    description = "Triton-based implementations of causal linear attention";
+    homepage = "https://github.com/fla-org/flash-linear-attention";
+    changelog = "https://github.com/fla-org/flash-linear-attention/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ BatteredBunny ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6f31ae9c35a3..3e36fb99dccb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5695,6 +5695,8 @@ self: super: with self; {
 
   flash-attn = callPackage ../development/python-modules/flash-attn { };
 
+  flash-linear-attention = callPackage ../development/python-modules/flash-linear-attention { };
+
   flash-mla = callPackage ../development/python-modules/flash-mla { };
 
   flashinfer = callPackage ../development/python-modules/flashinfer { };
