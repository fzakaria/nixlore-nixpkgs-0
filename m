From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.py-arwen: init at 0.0.5-unstable-2026-04-07
Date: Mon, 18 May 2026 15:22:50 +0000
Message-ID: <521621.patch.f35fa787a69c@nixpkgs.nixlore.dev>
In-Reply-To: <521621@nixpkgs.nixlore.dev>
References: <521621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521621/commits/f35fa787a69cf13a90e349b4d614673a7ab1985e
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-arwen/default.nix       | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-arwen/default.nix

diff --git a/pkgs/development/python-modules/py-arwen/default.nix b/pkgs/development/python-modules/py-arwen/default.nix
new file mode 100644
index 000000000000..affd282efc18
--- /dev/null
+++ b/pkgs/development/python-modules/py-arwen/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  rustPlatform,
+  arwen,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "py-arwen";
+  pyproject = true;
+
+  inherit (arwen)
+    version
+    src
+    ;
+
+  sourceRoot = "${finalAttrs.src.name}/py-arwen";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      ;
+    hash = "sha256-SJ3RZ/kCfMJb26uaJEQzA2NXOCudyqbJpbvC4d/R/T8=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    # conflicts with built module
+    rm -r arwen
+  '';
+
+  pythonImportsCheck = [
+    "arwen"
+  ];
+
+  meta = {
+    inherit (arwen.meta)
+      description
+      homepage
+      license
+      platforms
+      maintainers
+      teams
+      ;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 75a1ff10b2df..9f16c9eb5d9e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13257,6 +13257,8 @@ self: super: with self; {
 
   py-aosmith = callPackage ../development/python-modules/py-aosmith { };
 
+  py-arwen = callPackage ../development/python-modules/py-arwen { };
+
   py-bip39-bindings = callPackage ../development/python-modules/py-bip39-bindings { };
 
   py-canary = callPackage ../development/python-modules/py-canary { };
