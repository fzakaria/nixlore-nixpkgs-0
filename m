From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python3Packages.dbus-networkdevices: init at 2026.7.0
Date: Tue, 06 Oct 2026 03:41:27 +0000
Message-ID: <570735.patch.3e91b874d5d7@nixpkgs.nixlore.dev>
In-Reply-To: <570735@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735/commits/3e91b874d5d7e86ee642571630ac96850ab29710
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dbus-networkdevices/default.nix           | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/dbus-networkdevices/default.nix

diff --git a/pkgs/development/python-modules/dbus-networkdevices/default.nix b/pkgs/development/python-modules/dbus-networkdevices/default.nix
new file mode 100644
index 000000000000..5129d24e3a0c
--- /dev/null
+++ b/pkgs/development/python-modules/dbus-networkdevices/default.nix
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
+  pname = "dbus-networkdevices";
+  version = "2026.7.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "dbus_networkdevices";
+    inherit (finalAttrs) version;
+    hash = "sha256-SrKC+KZsgrOQ18WO8PfTk6GObObM2KJNN6ppJr32EIU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ jeepney ];
+
+  # Upstream ships no test suite.
+  doCheck = false;
+
+  pythonImportsCheck = [ "dbus_networkdevices" ];
+
+  meta = {
+    description = "Connected network devices using DBus";
+    homepage = "https://github.com/bkbilly/dbus_networkdevices";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      giggio
+      bkbilly
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a3c8332521f7..92feab418d32 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4282,6 +4282,8 @@ self: super: with self; {
 
   dbus-mediaplayer = callPackage ../development/python-modules/dbus-mediaplayer { };
 
+  dbus-networkdevices = callPackage ../development/python-modules/dbus-networkdevices { };
+
   dbus-next = callPackage ../development/python-modules/dbus-next { };
 
   dbus-python = callPackage ../development/python-modules/dbus-python { inherit (pkgs) dbus; };
