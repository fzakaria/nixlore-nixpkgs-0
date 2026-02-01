From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.trame-server: init at 3.13.0
Date: Sun, 01 Feb 2026 22:45:33 +0000
Message-ID: <486070.patch.28584e46b59d@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070/commits/28584e46b59daa5df314aec340e37228f474975a
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame-server/default.nix   | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-server/default.nix

diff --git a/pkgs/development/python-modules/trame-server/default.nix b/pkgs/development/python-modules/trame-server/default.nix
new file mode 100644
index 000000000000..d9d57c92fa79
--- /dev/null
+++ b/pkgs/development/python-modules/trame-server/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  nix-update-script,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  more-itertools,
+  trame-common,
+  wslink,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "trame-server";
+  version = "3.13.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "trame_server";
+    hash = "sha256-ORIK4lGcpgKgmGGGlJ+X7XkjUlzJem7ejlYmOn9IVJ8=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    more-itertools
+    trame-common
+    wslink
+  ];
+
+  pythonImportsCheck = [
+    "trame_server"
+    "trame_server.client"
+    "trame_server.controller"
+    "trame_server.core"
+    "trame_server.http"
+    "trame_server.protocol"
+    "trame_server.state"
+    "trame_server.ui"
+    "trame_server.utils"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Internal server side implementation of trame";
+    homepage = "https://github.com/Kitware/trame-server";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cjshearer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0438f429bcd9..aa5c1b997db0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21418,6 +21418,8 @@ self: super: with self; {
 
   trame-components = callPackage ../development/python-modules/trame-components { };
 
+  trame-server = callPackage ../development/python-modules/trame-server { };
+
   trampoline = callPackage ../development/python-modules/trampoline { };
 
   transaction = callPackage ../development/python-modules/transaction { };
