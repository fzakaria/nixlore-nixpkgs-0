From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pycsspeechtts: init at 1.0.8
Date: Sat, 19 Jul 2025 19:17:26 +0000
Message-ID: <426736.patch.fa656503d3f6@nixpkgs.nixlore.dev>
In-Reply-To: <426736@nixpkgs.nixlore.dev>
References: <426736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426736/commits/fa656503d3f60cfde0d1c4d1b580513fefc64350
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycsspeechtts/default.nix  | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycsspeechtts/default.nix

diff --git a/pkgs/development/python-modules/pycsspeechtts/default.nix b/pkgs/development/python-modules/pycsspeechtts/default.nix
new file mode 100644
index 000000000000..4bacfe774472
--- /dev/null
+++ b/pkgs/development/python-modules/pycsspeechtts/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  hatchling,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "pycsspeechtts";
+  version = "1.0.8";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-kgof0T22VRU96pKAWuEBo56F6t7o2X/xRS/L5B7UYDY=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ requests ];
+
+  # Tests require API key and network access
+  doCheck = false;
+
+  pythonImportsCheck = [ "pycsspeechtts" ];
+
+  meta = {
+    description = "Python library for Microsoft Cognitive Services Text-to-Speech";
+    homepage = "https://github.com/jeroenterheerdt/pycsspeechtts";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d1c3b993c15..35fb203f9519 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12516,6 +12516,8 @@ self: super: with self; {
 
   pycsdr = callPackage ../development/python-modules/pycsdr { };
 
+  pycsspeechtts = callPackage ../development/python-modules/pycsspeechtts { };
+
   pyct = callPackage ../development/python-modules/pyct { };
 
   pyctr = callPackage ../development/python-modules/pyctr { };
