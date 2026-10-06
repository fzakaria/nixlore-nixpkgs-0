From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python3Packages.xlib-hotkeys: init at 2024.3.0
Date: Tue, 06 Oct 2026 03:41:29 +0000
Message-ID: <570735.patch.7db78ef2c8ed@nixpkgs.nixlore.dev>
In-Reply-To: <570735@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735/commits/7db78ef2c8ed6fd4c033fcce4a5e5440f18c6eaf
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xlib-hotkeys/default.nix   | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/xlib-hotkeys/default.nix

diff --git a/pkgs/development/python-modules/xlib-hotkeys/default.nix b/pkgs/development/python-modules/xlib-hotkeys/default.nix
new file mode 100644
index 000000000000..306961b110e8
--- /dev/null
+++ b/pkgs/development/python-modules/xlib-hotkeys/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  python-xlib,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "xlib-hotkeys";
+  version = "2024.3.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "xlib_hotkeys";
+    inherit (finalAttrs) version;
+    hash = "sha256-KRGoZ45OgU5UOMZImTDIrgTXFPzaAN0N/IvHeonW2UU=";
+  };
+
+  # Upstream pins its build backend with `~=` to versions from 2023. Nothing in the build actually
+  # needs them, and nixpkgs checks build dependencies, so relax them to what is available.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'requires = ["setuptools~=68.0.0", "wheel~=0.40.0"]' 'requires = ["setuptools"]'
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ python-xlib ];
+
+  # Upstream ships no test suite.
+  doCheck = false;
+
+  pythonImportsCheck = [ "xlib_hotkeys" ];
+
+  meta = {
+    description = "Register keyboard hotkeys to a callback function";
+    homepage = "https://github.com/bkbilly/xlib_hotkeys";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      giggio
+      bkbilly
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 892fd08d26e5..36ab32a296a3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23285,6 +23285,8 @@ self: super: with self; {
 
   xknxproject = callPackage ../development/python-modules/xknxproject { };
 
+  xlib-hotkeys = callPackage ../development/python-modules/xlib-hotkeys { };
+
   xlrd = callPackage ../development/python-modules/xlrd { };
 
   xlsx2csv = callPackage ../development/python-modules/xlsx2csv { };
