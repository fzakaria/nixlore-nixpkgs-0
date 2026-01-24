From: "qb114514" <GNUqb114514@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.ufo-extractor: init at 0.8.1
Date: Sat, 24 Jan 2026 11:17:04 +0000
Message-ID: <483334.patch.9d8d14de23bf@nixpkgs.nixlore.dev>
In-Reply-To: <483334@nixpkgs.nixlore.dev>
References: <483334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483334/commits/9d8d14de23bfc9c7f9dd7a69e1f54f12bc1aa03e
X-GitHub-Login: GNUqb114514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ufo-extractor/default.nix  | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/ufo-extractor/default.nix

diff --git a/pkgs/development/python-modules/ufo-extractor/default.nix b/pkgs/development/python-modules/ufo-extractor/default.nix
new file mode 100644
index 000000000000..9ed9e57d5fce
--- /dev/null
+++ b/pkgs/development/python-modules/ufo-extractor/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  setuptools-scm,
+  fonttools,
+  fontfeatures,
+  fetchPypi,
+}:
+buildPythonPackage rec {
+  pname = "ufo-extractor";
+  version = "0.8.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "ufo_extractor";
+    inherit version;
+    extension = "zip";
+    hash = "sha256-5MK6NFjcwO4gOjoW2Ibzc25Qw2taTpBrl+XcxIbhhj0=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    fonttools
+    fontfeatures
+  ];
+
+  meta = {
+    description = "Tools for extracting data from font binaries into UFO objects.";
+    homepage = "https://github.com/robotools/extractor";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      qb114514
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a470c5d9cb20..0bd8f0b65939 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20010,6 +20010,8 @@ self: super: with self; {
 
   ufmt = callPackage ../development/python-modules/ufmt { };
 
+  ufo-extractor = callPackage ../development/python-modules/ufo-extractor { };
+
   ufo2ft = callPackage ../development/python-modules/ufo2ft { };
 
   ufolib2 = callPackage ../development/python-modules/ufolib2 { };
