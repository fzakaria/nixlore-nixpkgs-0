From: "Hugo McNally" <hugo.mcnally@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyslang: init at 9.1
Date: Mon, 05 Jan 2026 12:12:03 +0000
Message-ID: <477126.patch.ceacfecfb4a5@nixpkgs.nixlore.dev>
In-Reply-To: <477126@nixpkgs.nixlore.dev>
References: <477126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477126/commits/ceacfecfb4a5a9b6f37b67d91e825be5c2c33a81
X-GitHub-Login: HU90m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 pkgs/by-name/sv/sv-lang/package.nix           |  7 ++++-
 .../python-modules/pyslang/default.nix        | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 4 files changed, 42 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/pyslang/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c972ea8a2618..df18235f438d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10796,6 +10796,12 @@
     githubId = 15371828;
     name = "Hugo Lageneste";
   };
+  hugom = {
+    email = "hugo.mcnally@gmail.com";
+    github = "HU90m";
+    githubId = 45573837;
+    name = "Hugo McNally";
+  };
   hugoreeves = {
     email = "hugo@hugoreeves.com";
     github = "HugoReeves";
diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
index 8ab3836fc923..c7bf3b420bc7 100644
--- a/pkgs/by-name/sv/sv-lang/package.nix
+++ b/pkgs/by-name/sv/sv-lang/package.nix
@@ -33,12 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
     "-DCMAKE_INSTALL_LIBDIR=lib"
 
+    "-DSLANG_INCLUDE_PYLIB=ON"
     "-DSLANG_INCLUDE_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
   ];
 
   nativeBuildInputs = [
     cmake
-    python3
+    (python3.withPackages (pyPkgs: with pyPkgs; [ pybind11 ]))
     ninja
   ];
 
@@ -56,6 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
   # The error occurs when using catch2_3 in nixpkgs, not when fetching catch2_3 using CMake
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  # Pass through the python version for which the pylib (python extension
+  # module) was built for.
+  passthru.pythonVersion = python3.pythonVersion;
+
   meta = {
     description = "SystemVerilog compiler and language services";
     homepage = "https://github.com/MikePopoloski/slang";
diff --git a/pkgs/development/python-modules/pyslang/default.nix b/pkgs/development/python-modules/pyslang/default.nix
new file mode 100644
index 000000000000..90ecaf263708
--- /dev/null
+++ b/pkgs/development/python-modules/pyslang/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildPythonPackage,
+  sv-lang,
+  python,
+}:
+buildPythonPackage {
+  pname = "pyslang";
+  version = sv-lang.version;
+  format = "other";
+
+  disabled = python.pythonVersion != sv-lang.pythonVersion;
+
+  src = sv-lang;
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/${python.sitePackages}
+    cp $src/pyslang.*.so $out/${python.sitePackages}/
+  '';
+
+  pythonImportsCheck = [ "pyslang" ];
+
+  meta = sv-lang.meta // {
+    description = "Python bindings for the slang SystemVerilog parser.";
+    maintainers = with lib.maintainers; [ hugom ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85854a912bbd..8b14f490423d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14651,6 +14651,8 @@ self: super: with self; {
 
   pyskyqremote = callPackage ../development/python-modules/pyskyqremote { };
 
+  pyslang = callPackage ../development/python-modules/pyslang { };
+
   pyslim = callPackage ../development/python-modules/pyslim { };
 
   pyslurm = callPackage ../development/python-modules/pyslurm { inherit (pkgs) slurm; };
