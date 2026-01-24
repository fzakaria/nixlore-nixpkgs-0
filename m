From: "qb114514" <GNUqb114514@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.foundrytools: init at 0.1.4
Date: Sat, 24 Jan 2026 11:17:05 +0000
Message-ID: <483334.patch.2d756dc33217@nixpkgs.nixlore.dev>
In-Reply-To: <483334@nixpkgs.nixlore.dev>
References: <483334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483334/commits/2d756dc332175aa40e39684814c66edcfafa86f3
X-GitHub-Login: GNUqb114514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has a newer version, but it can't be packed since one of
its dependencies, fonttools, is too old.
---
 .../python-modules/foundrytools/default.nix   | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/foundrytools/default.nix

diff --git a/pkgs/development/python-modules/foundrytools/default.nix b/pkgs/development/python-modules/foundrytools/default.nix
new file mode 100644
index 000000000000..989afdb13ee6
--- /dev/null
+++ b/pkgs/development/python-modules/foundrytools/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  afdko,
+  cffsubr,
+  defcon,
+  dehinter,
+  fonttools,
+  ttfautohint-py,
+  ufo2ft,
+  ufolib2,
+  fetchPypi,
+  ufo-extractor,
+}:
+buildPythonPackage rec {
+  pname = "foundrytools";
+  version = "0.1.4"; # NEWER AVAILABLE: 0.1.5
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-pWHSIhj0g1jUs6ij5o2NGcDBrgJDBCXjQyJmSpYOxfo=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    afdko
+    cffsubr
+    defcon
+    dehinter
+    fonttools
+    ttfautohint-py
+    ufo-extractor
+    ufo2ft
+    ufolib2
+  ];
+
+  meta = {
+    description = "A library for working with fonts in Python.";
+    homepage = "https://github.com/ftCLI/FoundryTools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      qb114514
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0bd8f0b65939..e983e3b68d6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5783,6 +5783,8 @@ self: super: with self; {
     inherit (pkgs) foundationdb;
   };
 
+  foundrytools = callPackage ../development/python-modules/foundrytools { };
+
   fountains = callPackage ../development/python-modules/fountains { };
 
   foxdot = callPackage ../development/python-modules/foxdot { };
