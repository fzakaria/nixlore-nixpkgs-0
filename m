From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.flatlatex: init at 0.15
Date: Sat, 06 Sep 2025 00:42:39 +0000
Message-ID: <440551.patch.8432ab232e64@nixpkgs.nixlore.dev>
In-Reply-To: <440551@nixpkgs.nixlore.dev>
References: <440551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440551/commits/8432ab232e64d1cb33f88b773a8aa2e3191f08dd
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: renesat <self@renesat.me>

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 .../python-modules/flatlatex/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/flatlatex/default.nix

diff --git a/pkgs/development/python-modules/flatlatex/default.nix b/pkgs/development/python-modules/flatlatex/default.nix
new file mode 100644
index 000000000000..78ae40b72ee6
--- /dev/null
+++ b/pkgs/development/python-modules/flatlatex/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pytestCheckHook,
+  regex,
+}:
+
+buildPythonPackage rec {
+  pname = "flatlatex";
+  version = "0.15";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-UXDhvNT8y1K9vf8wCxS2hzBIO8RvaiqJ964rsCTk0Tk=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    regex
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "flatlatex"
+  ];
+
+  meta = {
+    description = "LaTeX math converter to unicode text";
+    homepage = "https://github.com/jb-leger/flatlatex";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [
+      euxane
+      renesat
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c5c0893d2ca6..8a2e7f00337b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5355,6 +5355,8 @@ self: super: with self; {
 
   flatdict = callPackage ../development/python-modules/flatdict { };
 
+  flatlatex = callPackage ../development/python-modules/flatlatex { };
+
   flatten-dict = callPackage ../development/python-modules/flatten-dict { };
 
   flatten-json = callPackage ../development/python-modules/flatten-json { };
