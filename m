From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.linuxdoc: init at 20240924
Date: Wed, 04 Feb 2026 00:43:00 +0000
Message-ID: <486778.patch.27f83dc6ceab@nixpkgs.nixlore.dev>
In-Reply-To: <486778@nixpkgs.nixlore.dev>
References: <486778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486778/commits/27f83dc6ceabc9ca24ef28cf2d56c5a2cde74cbc
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/linuxdoc/default.nix       | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/linuxdoc/default.nix

diff --git a/pkgs/development/python-modules/linuxdoc/default.nix b/pkgs/development/python-modules/linuxdoc/default.nix
new file mode 100644
index 000000000000..9e394c43e7c9
--- /dev/null
+++ b/pkgs/development/python-modules/linuxdoc/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  fspath,
+  docutils,
+  sphinx,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "linuxdoc";
+  version = "20240924";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "return42";
+    repo = "linuxdoc";
+    tag = finalAttrs.version;
+    hash = "sha256-UOOIl+HWI7bK6iWrADTgrGvom++178yPYmyI+qTwVlg=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    fspath
+    docutils
+    sphinx
+  ];
+
+  pythonImportsCheck = [ "linuxdoc" ];
+
+  meta = {
+    description = "Sphinx-doc extensions for sophisticated C developer";
+    homepage = "https://github.com/return42/linuxdoc";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ skohtv ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03aa206edc69..8e1d05d23630 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8838,6 +8838,8 @@ self: super: with self; {
 
   linode-metadata = callPackage ../development/python-modules/linode-metadata { };
 
+  linuxdoc = callPackage ../development/python-modules/linuxdoc { };
+
   linuxfd = callPackage ../development/python-modules/linuxfd { };
 
   linuxpy = callPackage ../development/python-modules/linuxpy { };
