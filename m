From: "Wu, Zhenyu" <wuzhenyu@ustc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clipman: init at 3.3.3
Date: Tue, 27 Jan 2026 11:09:29 +0000
Message-ID: <484357.patch.a57b91623200@nixpkgs.nixlore.dev>
In-Reply-To: <484357@nixpkgs.nixlore.dev>
References: <484357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484357/commits/a57b916232001a60fb5141354edcbb94844922f3
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 .../python-modules/clipman/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/clipman/default.nix

diff --git a/pkgs/development/python-modules/clipman/default.nix b/pkgs/development/python-modules/clipman/default.nix
new file mode 100644
index 000000000000..8f131f8f09fc
--- /dev/null
+++ b/pkgs/development/python-modules/clipman/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  dbus-next,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "clipman";
+  version = "3.3.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "NikitaBeloglazov";
+    repo = "clipman";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-m50yxbbMBLooVQD1QYQi6QekaiQlzTHXSJIMdU+/+Rw=";
+  };
+
+  buildInputs = [
+    dbus-next
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonImportsCheck = [
+    "clipman"
+  ];
+
+  # no tests
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/NikitaBeloglazov/clipman";
+    description = "Python3 module for working with clipboard";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ Freed-Wu ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13735ac2daf2..0787dad86af6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2816,6 +2816,8 @@ self: super: with self; {
 
   clip-anytorch = callPackage ../development/python-modules/clip-anytorch { };
 
+  clipman = callPackage ../development/python-modules/clipman { };
+
   clize = callPackage ../development/python-modules/clize { };
 
   clldutils = callPackage ../development/python-modules/clldutils { };
