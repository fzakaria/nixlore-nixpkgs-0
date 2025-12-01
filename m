From: "Vinetos" <valentin@vinetos.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.gnocchiclient: init at 7.2.0
Date: Mon, 01 Dec 2025 14:59:20 +0000
Message-ID: <466847.patch.d542a8b0e4ba@nixpkgs.nixlore.dev>
In-Reply-To: <466847@nixpkgs.nixlore.dev>
References: <466847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466847/commits/d542a8b0e4ba0f9c4ffbd914ff8cccb0f566babf
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-gnocchiclient/default.nix          | 78 +++++++++++++++++++
 .../python-openstackclient/default.nix        |  2 +
 pkgs/top-level/all-packages.nix               |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-gnocchiclient/default.nix

diff --git a/pkgs/development/python-modules/python-gnocchiclient/default.nix b/pkgs/development/python-modules/python-gnocchiclient/default.nix
new file mode 100644
index 000000000000..3b63697431d6
--- /dev/null
+++ b/pkgs/development/python-modules/python-gnocchiclient/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  cliff,
+  debtcollector,
+  futurist,
+  iso8601,
+  keystoneauth1,
+  python-dateutil,
+  ujson,
+
+  # tests and doc
+  flake8,
+  python-openstackclient,
+  pytestCheckHook,
+  pytest-xdist,
+  openstackdocstheme,
+  sphinx,
+  sphinxcontrib-apidoc,
+}:
+
+buildPythonPackage rec {
+  pname = "python-gnocchiclient";
+  version = "7.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gnocchixyz";
+    repo = "python-gnocchiclient";
+    tag = version;
+    hash = "sha256-6j33+r4ZWg04on/mIorx8sZ09wgszfQVUjgxzR6LlI8=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = [
+    openstackdocstheme
+    sphinx
+    sphinxcontrib-apidoc
+  ];
+
+  dependencies = [
+    cliff
+    debtcollector
+    futurist
+    iso8601
+    keystoneauth1
+    python-dateutil
+    ujson
+  ];
+
+  nativeCheckInputs = [
+    flake8
+    python-openstackclient
+    pytestCheckHook
+    pytest-xdist
+  ];
+
+  pythonImportsCheck = [ "gnocchiclient" ];
+
+  meta = with lib; {
+    description = "Python client library for Gnocchi";
+    homepage = "https://github.com/gnocchixyz/python-gnocchiclient";
+    mainProgram = "gnocchi";
+    license = licenses.asl20;
+    teams = [ teams.openstack ];
+  };
+}
diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
index 41cad8e5e65f..ceacaf8ecc2e 100644
--- a/pkgs/development/python-modules/python-openstackclient/default.nix
+++ b/pkgs/development/python-modules/python-openstackclient/default.nix
@@ -11,6 +11,7 @@
   python-barbicanclient,
   python-cinderclient,
   python-designateclient,
+  python-gnocchiclient,
   python-heatclient,
   python-ironicclient,
   python-keystoneclient,
@@ -84,6 +85,7 @@ buildPythonPackage rec {
       python-aodhclient
       python-barbicanclient
       python-designateclient
+      python-gnocchiclient
       python-heatclient
       python-ironicclient
       python-magnumclient
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb80334a36b6..6562874ece46 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8133,6 +8133,7 @@ with pkgs;
   });
   barbicanclient = with python313Packages; toPythonApplication python-barbicanclient;
   glanceclient = with python313Packages; toPythonApplication python-glanceclient;
+  gnocchiclient = with python313Packages; toPythonApplication python-gnocchiclient;
   heatclient = with python313Packages; toPythonApplication python-heatclient;
   ironicclient = with python313Packages; toPythonApplication python-ironicclient;
   magnumclient = with python313Packages; toPythonApplication python-magnumclient;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ee7cfdce87b..61ad7cefaa45 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15131,6 +15131,8 @@ self: super: with self; {
 
   python-glanceclient = callPackage ../development/python-modules/python-glanceclient { };
 
+  python-gnocchiclient = callPackage ../development/python-modules/python-gnocchiclient { };
+
   python-gnupg = callPackage ../development/python-modules/python-gnupg { };
 
   python-google-drive-api = callPackage ../development/python-modules/python-google-drive-api { };
