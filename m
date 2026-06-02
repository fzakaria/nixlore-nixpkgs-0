From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.slidge-style-parser: init at 0.2.0
Date: Tue, 02 Jun 2026 19:31:09 +0000
Message-ID: <527267.patch.33da92ed5463@nixpkgs.nixlore.dev>
In-Reply-To: <527267@nixpkgs.nixlore.dev>
References: <527267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527267/commits/33da92ed54631e44b88469b137f60893d8df9e43
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../slidge-style-parser/default.nix           | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/slidge-style-parser/default.nix

diff --git a/pkgs/development/python-modules/slidge-style-parser/default.nix b/pkgs/development/python-modules/slidge-style-parser/default.nix
new file mode 100644
index 000000000000..c6326147155e
--- /dev/null
+++ b/pkgs/development/python-modules/slidge-style-parser/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromCodeberg,
+
+  setuptools,
+  setuptools-scm,
+  setuptools-rust,
+  rustPlatform,
+  rustc,
+  cargo,
+
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "slidge-style-parser";
+  version = "0.2.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "slidge";
+    repo = "style-parser";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-T3kzi/fnu5bHB13Sn1Yk3VlSxneUORrqiy7Dh3Uxp2w=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    hash = "sha256-9o9w2ZGYDoEKoG+lnNwT6L7uUxotKOp5h1ViQa0QtfY=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+    setuptools-rust
+    rustPlatform.cargoSetupHook
+    rustc
+    cargo
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "A parsing library for Slidge";
+    homepage = "https://codeberg.org/slidge/style-parser";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ haansn08 ];
+  };
+
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c1601b55a734..eb4f1a6882fb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18732,6 +18732,8 @@ self: super: with self; {
 
   slidge = callPackage ../development/python-modules/slidge { };
 
+  slidge-style-parser = callPackage ../development/python-modules/slidge-style-parser { };
+
   slip10 = callPackage ../development/python-modules/slip10 { };
 
   slither-analyzer = callPackage ../development/python-modules/slither-analyzer { };
