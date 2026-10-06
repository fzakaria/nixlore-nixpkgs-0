From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python3Packages.dbus-mediaplayer: init at 2026.7.0
Date: Tue, 06 Oct 2026 03:41:26 +0000
Message-ID: <570735.patch.6e81a7c6ee50@nixpkgs.nixlore.dev>
In-Reply-To: <570735@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735/commits/6e81a7c6ee50e71cc41e0146f509fabf530c7cf4
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dbus-mediaplayer/default.nix              | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/dbus-mediaplayer/default.nix

diff --git a/pkgs/development/python-modules/dbus-mediaplayer/default.nix b/pkgs/development/python-modules/dbus-mediaplayer/default.nix
new file mode 100644
index 000000000000..934526739a75
--- /dev/null
+++ b/pkgs/development/python-modules/dbus-mediaplayer/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  jeepney,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dbus-mediaplayer";
+  version = "2026.7.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "dbus_mediaplayer";
+    inherit (finalAttrs) version;
+    hash = "sha256-LKr/DdnceXfmS7V03HoiOEWshRdFJltoDetYap31ZOU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ jeepney ];
+
+  # Upstream ships no test suite.
+  doCheck = false;
+
+  pythonImportsCheck = [ "dbus_mediaplayer" ];
+
+  meta = {
+    description = "Currently playing media using DBus";
+    homepage = "https://github.com/bkbilly/dbus_mediaplayer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      giggio
+      bkbilly
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5eb5ca618941..a3c8332521f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4280,6 +4280,8 @@ self: super: with self; {
 
   dbus-idle = callPackage ../development/python-modules/dbus-idle { };
 
+  dbus-mediaplayer = callPackage ../development/python-modules/dbus-mediaplayer { };
+
   dbus-next = callPackage ../development/python-modules/dbus-next { };
 
   dbus-python = callPackage ../development/python-modules/dbus-python { inherit (pkgs) dbus; };
