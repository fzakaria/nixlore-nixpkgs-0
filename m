From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ty: init at 0.0.20
Date: Mon, 02 Mar 2026 18:41:08 +0000
Message-ID: <495909.patch.f06a9f3e793d@nixpkgs.nixlore.dev>
In-Reply-To: <495909@nixpkgs.nixlore.dev>
References: <495909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495909/commits/f06a9f3e793dac05f4331f8fa23a2736aa303c57
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to `python3Packages.ruff` and `python3Packages.uv`, the Python
module for ty allows for the ty binary to be searched for, e.g. for
subprocess CLI invocations.

This derivation uses the same tricks to speedup its build by referencing
the nixpkgs ty binary instead of rebuilding from scratch.
---
 .../development/python-modules/ty/default.nix | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/ty/default.nix

diff --git a/pkgs/development/python-modules/ty/default.nix b/pkgs/development/python-modules/ty/default.nix
new file mode 100644
index 000000000000..799eb31759e8
--- /dev/null
+++ b/pkgs/development/python-modules/ty/default.nix
@@ -0,0 +1,46 @@
+{
+  buildPythonPackage,
+  hatchling,
+  lib,
+  ty,
+}:
+
+buildPythonPackage {
+  inherit (ty)
+    pname
+    version
+    src
+    meta
+    ;
+  pyproject = true;
+
+  build-system = [ hatchling ];
+
+  postPatch =
+    # Add the path to the ty binary as a fallback after other path search methods have been exhausted
+    ''
+      substituteInPlace python/ty/_find_ty.py \
+        --replace-fail \
+        'sysconfig.get_path("scripts", scheme=_user_scheme()),' \
+        'sysconfig.get_path("scripts", scheme=_user_scheme()), "${baseNameOf (lib.getExe ty)}",'
+    ''
+    # Sidestep the maturin build system in favour of reusing the binary already built by nixpkgs,
+    # to avoid rebuilding the ty binary for every active python package set.
+    + ''
+      substituteInPlace pyproject.toml \
+        --replace-fail 'requires = ["maturin>=1.0,<2.0"]' 'requires = ["hatchling"]' \
+        --replace-fail 'build-backend = "maturin"' 'build-backend = "hatchling.build"'
+
+      cat >> pyproject.toml <<EOF
+      [tool.hatch.build]
+      packages = ['python/ty']
+
+      EOF
+    '';
+
+  postInstall = ''
+    mkdir -p $out/bin && ln -s ${lib.getExe ty} $out/bin/ty
+  '';
+
+  pythonImportsCheck = [ "ty" ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e27fb27d8d6..0171634c2910 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19685,6 +19685,8 @@ self: super: with self; {
 
   txzmq = callPackage ../development/python-modules/txzmq { };
 
+  ty = callPackage ../development/python-modules/ty { inherit (pkgs) ty; };
+
   type-infer = callPackage ../development/python-modules/type-infer { };
 
   typechecks = callPackage ../development/python-modules/typechecks { };
