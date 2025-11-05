From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clingo: init at 5.8.0
Date: Wed, 05 Nov 2025 10:27:45 +0000
Message-ID: <458780.patch.2144661f06c7@nixpkgs.nixlore.dev>
In-Reply-To: <458780@nixpkgs.nixlore.dev>
References: <458780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458780/commits/2144661f06c794057adeb6a1d516b07f1791c1bc
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clingo/package.nix | 23 ++++++++++++++++++++++-
 pkgs/top-level/python-packages.nix |  7 +++++++
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clingo/package.nix b/pkgs/by-name/cl/clingo/package.nix
index 28474d20c47f..af8d7f3372c8 100644
--- a/pkgs/by-name/cl/clingo/package.nix
+++ b/pkgs/by-name/cl/clingo/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  withPython ? false,
+  python ? null,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,7 +20,26 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  cmakeFlags = [ "-DCLINGO_BUILD_WITH_PYTHON=OFF" ];
+  cmakeFlags =
+    if withPython then
+      [
+        "-DCLINGO_BUILD_WITH_PYTHON=ON"
+        "-DPYTHON_EXECUTABLE=${lib.getExe python.pythonOnBuildForHost}"
+      ]
+    else
+      [ "-DCLINGO_BUILD_WITH_PYTHON=OFF" ];
+
+  propagatedBuildInputs = lib.optionals withPython (
+    with python.pkgs;
+    [
+      python
+      cffi
+    ]
+  );
+
+  pythonImportsCheck = [
+    "clingo"
+  ];
 
   meta = {
     description = "ASP system to ground and solve logic programs";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f22805eed7cc..cf71f63dfc80 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2717,6 +2717,13 @@ self: super: with self; {
 
   clikit = callPackage ../development/python-modules/clikit { };
 
+  clingo = toPythonModule (
+    pkgs.clingo.override {
+      inherit python;
+      withPython = true;
+    }
+  );
+
   clint = callPackage ../development/python-modules/clint { };
 
   clintermission = callPackage ../development/python-modules/clintermission { };
