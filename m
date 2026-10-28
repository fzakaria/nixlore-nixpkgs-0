From: "Leonard Vincent Simon Pahlke" <leonardpahlke@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.omsdk: init at 1.2.519
Date: Wed, 28 Oct 2026 17:07:29 +0000
Message-ID: <580135.patch.6b603bae94e0@nixpkgs.nixlore.dev>
In-Reply-To: <580135@nixpkgs.nixlore.dev>
References: <580135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580135/commits/6b603bae94e08a9e7cd19d8d0ffbdd72c4c10562
X-GitHub-Login: leonardpahlke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dell OpenManage Python SDK, required by the dellemc.openmanage Ansible
collection (bundled in python3Packages.ansible) for its iDRAC modules.

PyPI only ships a wheel. The `future` dependency is dropped because it is
only used for `past.builtins.long` and python3Packages.future is disabled
on Python >= 3.13; the two imports are replaced with `long = int`.

Assisted-by: Claude (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../python-modules/omsdk/default.nix          | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/omsdk/default.nix

diff --git a/pkgs/development/python-modules/omsdk/default.nix b/pkgs/development/python-modules/omsdk/default.nix
new file mode 100644
index 000000000000..666b64888a12
--- /dev/null
+++ b/pkgs/development/python-modules/omsdk/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  python,
+  pysnmp,
+  pyyaml,
+  requests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "omsdk";
+  version = "1.2.519";
+  # PyPI only ships a wheel and the upstream GitHub repository is gone
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    format = "wheel";
+    hash = "sha256-w3GXhYce4oJszi315+b90Zmj2OpFyhITqkpZVD/U5EQ=";
+  };
+
+  dependencies = [
+    pysnmp
+    pyyaml
+    requests
+  ];
+
+  pythonRemoveDeps = [
+    # only used for `past.builtins.long`, which is replaced below;
+    # python3Packages.future is disabled on Python >= 3.13
+    "future"
+    # backport of a module that is part of the standard library
+    "ipaddress"
+    # not packaged and never imported
+    "pysnmp_mibs"
+  ];
+
+  postInstall = ''
+    for f in omdrivers/lifecycle/iDRAC/iDRAC{Config,Streaming}.py; do
+      substituteInPlace "$out/${python.sitePackages}/$f" \
+        --replace-fail "from past.builtins import long" "long = int"
+    done
+  '';
+
+  pythonImportsCheck = [
+    "omsdk"
+    "omsdk.sdkinfra"
+    "omsdk.sdkcreds"
+    "omsdk.sdkfile"
+    "omsdk.sdkprotopref"
+    "omsdk.http.sdkwsmanbase"
+    "omdrivers"
+    "omdrivers.enums.iDRAC.iDRAC"
+    "omdrivers.types.iDRAC.RAID"
+    "omdrivers.lifecycle.iDRAC.iDRACConfig"
+    "omdrivers.lifecycle.iDRAC.iDRACStreaming"
+  ];
+
+  meta = {
+    description = "Dell OpenManage Python SDK for managing PowerEdge servers and chassis";
+    longDescription = ''
+      Python library to automate the lifecycle management of Dell PowerEdge
+      servers through the iDRAC's Redfish and WS-Man interfaces. It is used by
+      the dellemc.openmanage Ansible collection.
+    '';
+    homepage = "https://pypi.org/project/omsdk/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ leonardpahlke ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fae408a16c86..aee6a657ff5f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12595,6 +12595,8 @@ self: super: with self; {
 
   omrdatasettools = callPackage ../development/python-modules/omrdatasettools { };
 
+  omsdk = callPackage ../development/python-modules/omsdk { };
+
   oncalendar = callPackage ../development/python-modules/oncalendar { };
 
   ondilo = callPackage ../development/python-modules/ondilo { };
