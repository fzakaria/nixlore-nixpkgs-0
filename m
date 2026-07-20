From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.vigra: init referencing pkgs.vigra
Date: Mon, 20 Jul 2026 17:04:37 +0000
Message-ID: <543910.patch.ddd5af6c36f5@nixpkgs.nixlore.dev>
In-Reply-To: <543910@nixpkgs.nixlore.dev>
References: <543910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543910/commits/ddd5af6c36f51f8415b32bbb065013f96c2cd924
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vigra/default.nix          | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/vigra/default.nix

diff --git a/pkgs/development/python-modules/vigra/default.nix b/pkgs/development/python-modules/vigra/default.nix
new file mode 100644
index 000000000000..512f7303e08e
--- /dev/null
+++ b/pkgs/development/python-modules/vigra/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  toPythonModule,
+  python,
+  vigra,
+  sphinx,
+  boost,
+  numpy,
+  pythonImportsCheckHook,
+}:
+
+toPythonModule (
+  (vigra.override {
+    python3 = python;
+    inherit boost;
+  }).overrideAttrs
+    (
+      finalAttrs: previousAttrs: {
+        cmakeFlags = previousAttrs.cmakeFlags or [ ] ++ [
+          (lib.cmakeBool "WITH_VIGRANUMPY" true)
+          "-DVIGRANUMPY_INSTALL_DIR=${placeholder "out"}/${python.sitePackages}"
+        ];
+
+        buildInputs = previousAttrs.buildInputs or [ ] ++ finalAttrs.passthru.dependencies;
+
+        nativeInstallCheckInputs = previousAttrs.nativeInstallCheckInputs ++ [
+          pythonImportsCheckHook
+        ];
+
+        pythonImportsCheckHook = [
+          "vigra"
+        ];
+
+        passthru = previousAttrs.passthru or { } // {
+          dependencies = [
+            boost
+            numpy
+          ];
+          doc = previousAttrs.passthru.tests.check.overrideAttrs (previousAttrs: {
+            nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [
+              sphinx
+            ];
+            dontUsePytestCheck = true;
+            dontPythonImportsCheck = true;
+          });
+        };
+      }
+    )
+)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 97d776f5369e..417cc36ebabc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21798,6 +21798,10 @@ self: super: with self; {
 
   viewstate = callPackage ../development/python-modules/viewstate { };
 
+  vigra = callPackage ../development/python-modules/vigra {
+    inherit (pkgs) vigra;
+  };
+
   vilfo-api-client = callPackage ../development/python-modules/vilfo-api-client { };
 
   vina = callPackage ../by-name/au/autodock-vina/python-bindings.nix { };
