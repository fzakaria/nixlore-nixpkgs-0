From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python3Packages.dbus-idle: init at 2026.9.0
Date: Tue, 06 Oct 2026 03:41:25 +0000
Message-ID: <570735.patch.d9f7b8982b8a@nixpkgs.nixlore.dev>
In-Reply-To: <570735@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735/commits/d9f7b8982b8ab916eb66422aa81e7a57e29a1204
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbus-idle/default.nix      | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/dbus-idle/default.nix

diff --git a/pkgs/development/python-modules/dbus-idle/default.nix b/pkgs/development/python-modules/dbus-idle/default.nix
new file mode 100644
index 000000000000..63649a48fd99
--- /dev/null
+++ b/pkgs/development/python-modules/dbus-idle/default.nix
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
+  pname = "dbus-idle";
+  version = "2026.9.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "dbus_idle";
+    inherit (finalAttrs) version;
+    hash = "sha256-r7vIeB08DgcqsR3DQv+6ggJnxn9XGKCc52moVOhYbH0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ jeepney ];
+
+  # Upstream ships no test suite.
+  doCheck = false;
+
+  pythonImportsCheck = [ "dbus_idle" ];
+
+  meta = {
+    description = "System idle time using DBus";
+    homepage = "https://github.com/bkbilly/dbus_idle";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      giggio
+      bkbilly
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 631c2c0f315e..5eb5ca618941 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4278,6 +4278,8 @@ self: super: with self; {
 
   dbus-fast = callPackage ../development/python-modules/dbus-fast { };
 
+  dbus-idle = callPackage ../development/python-modules/dbus-idle { };
+
   dbus-next = callPackage ../development/python-modules/dbus-next { };
 
   dbus-python = callPackage ../development/python-modules/dbus-python { inherit (pkgs) dbus; };
