From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.python-openstackclient: 10.0.0 -> 10.3.0
Date: Thu, 03 Sep 2026 03:22:12 +0000
Message-ID: <559362.patch.79b057ebb1e3@nixpkgs.nixlore.dev>
In-Reply-To: <559362@nixpkgs.nixlore.dev>
References: <559362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559362/commits/79b057ebb1e31593402f11f8c2c7e0452654e9a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-openstackclient/compare/10.0.0...10.3.0
---
 .../python-openstackclient/default.nix            | 15 +++++++--------
 .../python-openstackclient/fix-pyproject.patch    | 13 -------------
 2 files changed, 7 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-openstackclient/fix-pyproject.patch

diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
index a9ac07f09333..e15125c39a3d 100644
--- a/pkgs/development/python-modules/python-openstackclient/default.nix
+++ b/pkgs/development/python-modules/python-openstackclient/default.nix
@@ -11,7 +11,6 @@
   pbr,
   aodhclient,
   python-barbicanclient,
-  python-cinderclient,
   python-designateclient,
   python-heatclient,
   python-ironicclient,
@@ -36,20 +35,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-openstackclient";
-  version = "10.0.0";
+  version = "10.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-openstackclient";
     tag = finalAttrs.version;
-    hash = "sha256-UczEgOtZz4roIFg1R6RDGg0tiiiT6lAgJCdgpmK0960=";
+    hash = "sha256-xOvDAwnJGYbMJDG+lO1TCLRFavlciJRVmbjYqU/E1DY=";
   };
 
-  patches = [
-    ./fix-pyproject.patch
-  ];
-
   env.PBR_VERSION = finalAttrs.version;
 
   build-system = [
@@ -64,7 +59,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     osc-lib
     pbr
-    python-cinderclient
+    python-manilaclient
     python-keystoneclient
     requests
   ]
@@ -99,16 +94,20 @@ buildPythonPackage (finalAttrs: {
     # See https://github.com/openstack/python-openstackclient/blob/master/doc/source/contributor/plugins.rst
     cli-plugins = [
       aodhclient
+      # gnocchiclient not packaged
       osc-placement
       python-barbicanclient
+      # python-cyborgclient not packaged
       python-designateclient
       python-heatclient
       python-ironicclient
+      # python-ironic-inspector-client not packaged
       python-magnumclient
       python-manilaclient
       python-mistralclient
       python-neutronclient
       python-octaviaclient
+      # python-troveclient not packaged
       python-watcherclient
       python-zaqarclient
       python-zunclient
diff --git a/pkgs/development/python-modules/python-openstackclient/fix-pyproject.patch b/pkgs/development/python-modules/python-openstackclient/fix-pyproject.patch
deleted file mode 100644
index f04adec52144..000000000000
--- a/pkgs/development/python-modules/python-openstackclient/fix-pyproject.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/pyproject.toml b/pyproject.toml
-index 50d90b4c..b256bb2a 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -776,7 +776,7 @@ volume_summary = "openstackclient.volume.v3.volume:VolumeSummary"
- volume_revert = "openstackclient.volume.v3.volume:VolumeRevertToSnapshot"
- 
- [tool.setuptools.packages.find]
--include = ["openstackclient"]
-+include = ["openstackclient", "openstackclient.*"]
- 
- [tool.mypy]
- python_version = "3.11"
\ No newline at end of file
