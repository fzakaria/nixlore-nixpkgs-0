From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.dukpy: init at 0.6.0
Date: Sun, 27 Sep 2026 18:36:00 +0000
Message-ID: <567590.patch.efa73e59d587@nixpkgs.nixlore.dev>
In-Reply-To: <567590@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590/commits/efa73e59d58727ce3837e6422c3dd8466cac0b17
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dukpy/default.nix          | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-aliases.nix             |  1 -
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 48 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/dukpy/default.nix

diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
new file mode 100644
index 000000000000..7f51dfd164c4
--- /dev/null
+++ b/pkgs/development/python-modules/dukpy/default.nix
@@ -0,0 +1,44 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  mock,
+  pytestCheckHook,
+  setuptools,
+  webassets,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dukpy";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "amol-";
+    repo = "dukpy";
+    tag = finalAttrs.version;
+    hash = "sha256-BSgKu5sjWMGJt2zH2vHnWXGTRLxlX/+Dz2/lBTDJuWM=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    mock
+    pytestCheckHook
+    webassets
+  ];
+
+  preCheck = ''
+    rm -r dukpy
+  '';
+
+  pythonImportsCheck = [ "dukpy" ];
+
+  meta = {
+    description = "Simple JavaScript interpreter for Python";
+    homepage = "https://github.com/amol-/dukpy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ attila ];
+    mainProgram = "dukpy";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cccd730c76a4..600e59e4f45c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1466,6 +1466,8 @@ with pkgs;
 
   inherit (ocamlPackages) dune-release;
 
+  dukpy = with python3Packages; toPythonApplication dukpy;
+
   dune_2 = callPackage ../by-name/du/dune/package.nix {
     version = "2.9.3";
   };
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 23067f0e47a0..1f5242d52882 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -250,7 +250,6 @@ mapAliases {
   dragonfly = dragonfly2; # Added 2026-11-07
   duckduckgo-search = throw "duckduckgo-search was renamed to ddgs, use ddgs instead"; # added 2025-10-20
   duct-py = duct; # added 2026-10-13
-  dukpy = throw "'dukpy' was removed as the only consumer pyload-ng was removed"; # added 2026-03-21
   dynd = throw "'dynd' has been removed due to lack of maintenance"; # added 2026-03-24
   e3-testsuite = throw "e3-testsuite has been removed due to lack of maintenance"; # added 2026-11-17
   easyeda2ato = throw "easyeda2ato has been removed in favor of atopile-easyda2kicad"; # added 2025-06-08
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8fb6b2a79283..603a797190e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5420,6 +5420,8 @@ self: super: with self; {
 
   dufte = callPackage ../development/python-modules/dufte { };
 
+  dukpy = callPackage ../development/python-modules/dukpy { };
+
   dulwich = callPackage ../development/python-modules/dulwich { inherit (pkgs) gnupg; };
 
   dunamai = callPackage ../development/python-modules/dunamai { };
