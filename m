From: "Vinetos" <contact+git@vinetos.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.python-openstackclient: fix subpackages builds
Date: Mon, 09 Feb 2026 19:04:38 +0000
Message-ID: <488828.patch.40054a037253@nixpkgs.nixlore.dev>
In-Reply-To: <488828@nixpkgs.nixlore.dev>
References: <488828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488828/commits/40054a03725367aad6d611983982145fd5215819
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-openstackclient/default.nix         | 17 ++++++++++++++++-
 .../python-openstackclient/fix-pyproject.patch | 18 ++++++++++++++++++
 2 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/python-openstackclient/fix-pyproject.patch

diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
index 94a5d129c0c7..65f484710ea1 100644
--- a/pkgs/development/python-modules/python-openstackclient/default.nix
+++ b/pkgs/development/python-modules/python-openstackclient/default.nix
@@ -44,6 +44,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-CEz1v4e4NadSZ+qhotFtLB4y/KdhDZbDOohN8D9FB30=";
   };
 
+  patches = [
+    ./fix-pyproject.patch
+  ];
+
   env.PBR_VERSION = finalAttrs.version;
 
   build-system = [
@@ -79,7 +83,18 @@ buildPythonPackage (finalAttrs: {
     runHook postCheck
   '';
 
-  pythonImportsCheck = [ "openstackclient" ];
+  pythonImportsCheck = [
+    "openstackclient"
+    "openstackclient.api"
+    "openstackclient.common"
+    "openstackclient.compute"
+    "openstackclient.identity"
+    "openstackclient.image"
+    "openstackclient.network"
+    "openstackclient.object"
+    "openstackclient.volume"
+    "openstackclient.tests"
+  ];
 
   optional-dependencies = {
     # See https://github.com/openstack/python-openstackclient/blob/master/doc/source/contributor/plugins.rst
diff --git a/pkgs/development/python-modules/python-openstackclient/fix-pyproject.patch b/pkgs/development/python-modules/python-openstackclient/fix-pyproject.patch
new file mode 100644
index 000000000000..4ce54df89254
--- /dev/null
+++ b/pkgs/development/python-modules/python-openstackclient/fix-pyproject.patch
@@ -0,0 +1,18 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 37fb8d0c..21571714 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -730,10 +730,9 @@ volume_transfer_request_show = "openstackclient.volume.v3.volume_transfer_reques
+ volume_summary = "openstackclient.volume.v3.volume:VolumeSummary"
+ volume_revert = "openstackclient.volume.v3.volume:VolumeRevertToSnapshot"
+ 
+-[tool.setuptools]
+-packages = [
+-    "openstackclient"
+-]
++[tool.setuptools.packages.find]
++where = ["."]
++include = ["openstackclient*"]
+ 
+ [tool.mypy]
+ python_version = "3.10"
