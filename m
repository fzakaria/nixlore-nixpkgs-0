From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.dbus-notification: init at 2026.7.0
Date: Tue, 06 Oct 2026 03:41:28 +0000
Message-ID: <570735.patch.86084ad852c7@nixpkgs.nixlore.dev>
In-Reply-To: <570735@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735/commits/86084ad852c72cef9b4266d4c00e612c1bb1c9f9
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dbus-notification/default.nix             | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/dbus-notification/default.nix

diff --git a/pkgs/development/python-modules/dbus-notification/default.nix b/pkgs/development/python-modules/dbus-notification/default.nix
new file mode 100644
index 000000000000..33dfca1d4bbb
--- /dev/null
+++ b/pkgs/development/python-modules/dbus-notification/default.nix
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
+  pname = "dbus-notification";
+  version = "2026.7.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "dbus_notification";
+    inherit (finalAttrs) version;
+    hash = "sha256-W/503FQPlOdV7gXOCn8obpSGhXmrIeGzScZfeKNk30g=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ jeepney ];
+
+  # Upstream ships no test suite.
+  doCheck = false;
+
+  pythonImportsCheck = [ "dbus_notification" ];
+
+  meta = {
+    description = "Sends notifications using DBus";
+    homepage = "https://github.com/bkbilly/dbus_notification";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      giggio
+      bkbilly
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 92feab418d32..892fd08d26e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4286,6 +4286,8 @@ self: super: with self; {
 
   dbus-next = callPackage ../development/python-modules/dbus-next { };
 
+  dbus-notification = callPackage ../development/python-modules/dbus-notification { };
+
   dbus-python = callPackage ../development/python-modules/dbus-python { inherit (pkgs) dbus; };
 
   dbus-python-client-gen = callPackage ../development/python-modules/dbus-python-client-gen { };
