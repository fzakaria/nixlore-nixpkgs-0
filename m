From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.enum-tools: init at 0.13.0
Date: Thu, 16 Jul 2026 21:48:45 +0000
Message-ID: <542722.patch.c56aff11bc1f@nixpkgs.nixlore.dev>
In-Reply-To: <542722@nixpkgs.nixlore.dev>
References: <542722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542722/commits/c56aff11bc1fec1d5f93d728bdb41f72346fb734
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/enum-tools/default.nix     | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/enum-tools/default.nix

diff --git a/pkgs/development/python-modules/enum-tools/default.nix b/pkgs/development/python-modules/enum-tools/default.nix
new file mode 100644
index 000000000000..a4f4e742ebea
--- /dev/null
+++ b/pkgs/development/python-modules/enum-tools/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pygments,
+  whey,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "enum-tools";
+  version = "0.13.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "enum_tools";
+    inherit (finalAttrs) version;
+    hash = "sha256-DRMzXjYdMA3A+P2CyM+ZUUFyRvlnYUT17hdh62kCKOs=";
+  };
+
+  build-system = [
+    whey
+  ];
+
+  dependencies = [
+    pygments
+  ];
+
+  pythonImportsCheck = [ "enum_tools" ];
+
+  meta = {
+    description = "Tools to expand Python's enum module";
+    homepage = "https://github.com/domdfcoding/enum_tools";
+    license = lib.licenses.lgpl3;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59611c41a313..e4262aef71a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5465,6 +5465,8 @@ self: super: with self; {
 
   enturclient = callPackage ../development/python-modules/enturclient { };
 
+  enum-tools = callPackage ../development/python-modules/enum-tools { };
+
   env-canada = callPackage ../development/python-modules/env-canada { };
 
   environ-config = callPackage ../development/python-modules/environ-config { };
