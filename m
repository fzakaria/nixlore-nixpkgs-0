From: "Philip Trauth" <philip.trauth@ost.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Added Python package: Complexipy
Date: Tue, 16 Dec 2025 23:26:15 +0000
Message-ID: <471486.patch.8b3d98cefdf5@nixpkgs.nixlore.dev>
In-Reply-To: <471486@nixpkgs.nixlore.dev>
References: <471486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471486/commits/8b3d98cefdf5288141d4e2346a42b7ce70c48890
X-GitHub-Login: Drazhar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/complexipy/default.nix     | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/complexipy/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b4a42f031ea5..a27f392bb80c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26775,6 +26775,12 @@
       }
     ];
   };
+  traphi = {
+    email = "trauthp@gmail.com";
+    github = "drazhar";
+    githubId = 3040689;
+    name = "Philip Trauth";
+  };
   traverseda = {
     email = "traverse.da@gmail.com";
     github = "traverseda";
diff --git a/pkgs/development/python-modules/complexipy/default.nix b/pkgs/development/python-modules/complexipy/default.nix
new file mode 100644
index 000000000000..87eee182fcab
--- /dev/null
+++ b/pkgs/development/python-modules/complexipy/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  # Dependencies
+  tomli,
+  typer,
+}:
+buildPythonPackage rec {
+  pname = "complexipy";
+  version = "5.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rohaquinlop";
+    repo = "complexipy";
+    tag = version;
+    hash = "sha256-M2u8qfc0B5UPzEEGFPpE5chLnAz/jCsvPjj+nAfbXSs=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-m+ibMqwWf1CNKz1RhG7+GA601WmncQnRSxB+F8/3NRw=";
+  };
+
+  dependencies = [
+    tomli
+    typer
+  ];
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  meta = {
+    description = "Blazingly fast cognitive complexity analysis for Python, written in Rust.";
+    homepage = "https://github.com/rohaquinlop/complexipy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ traphi ];
+    mainProgram = "complexipy";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e1564a7a7234..866ef009c77e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3016,6 +3016,8 @@ self: super: with self; {
 
   compit-inext-api = callPackage ../development/python-modules/compit-inext-api { };
 
+  complexipy = callPackage ../development/python-modules/complexipy { };
+
   compliance-trestle = callPackage ../development/python-modules/compliance-trestle { };
 
   complycube = callPackage ../development/python-modules/complycube { };
