From: "Priyanshu Tripathi" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ixnetwork-restpy: init at 1.11.0
Date: Tue, 25 Aug 2026 12:54:43 +0000
Message-ID: <556393.patch.0f4ba4c46d39@nixpkgs.nixlore.dev>
In-Reply-To: <556393@nixpkgs.nixlore.dev>
References: <556393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556393/commits/0f4ba4c46d39d1529578b18bfb51a7d9a2394f69
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ixnetwork-restpy/default.nix              | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/ixnetwork-restpy/default.nix

diff --git a/pkgs/development/python-modules/ixnetwork-restpy/default.nix b/pkgs/development/python-modules/ixnetwork-restpy/default.nix
new file mode 100644
index 000000000000..ee71a3d9ff8a
--- /dev/null
+++ b/pkgs/development/python-modules/ixnetwork-restpy/default.nix
@@ -0,0 +1,55 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  packaging,
+  requests,
+  websocket-client,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ixnetwork-restpy";
+  version = "1.11.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "ixnetwork_restpy";
+    inherit (finalAttrs) version;
+    hash = "sha256-Ag8RGuWUr/hbQ5S/IpHhWivTuhd8L5eYAuAS8lOhesI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    packaging
+    requests
+    setuptools
+    websocket-client
+  ];
+
+  pythonImportsCheck = [
+    "ixnetwork_restpy"
+    "uhd_restpy"
+  ];
+
+  # The test suite requires a live IxNetwork chassis/session.
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/OpenIxia/ixnetwork_restpy/blob/-/RELEASENOTES.md";
+    description = "IxNetwork Python client library (RestPy)";
+    homepage = "https://github.com/OpenIxia/ixnetwork_restpy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c5b40fe324d1..48187c15e532 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8625,6 +8625,8 @@ self: super: with self; {
 
   ixia = callPackage ../development/python-modules/ixia { };
 
+  ixnetwork-restpy = callPackage ../development/python-modules/ixnetwork-restpy { };
+
   j2cli = callPackage ../development/python-modules/j2cli { };
 
   j2lint = callPackage ../development/python-modules/j2lint { };
