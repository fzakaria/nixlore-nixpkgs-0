From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] python3Packages.netbox-routing: move to package set
Date: Fri, 01 May 2026 14:49:38 +0000
Message-ID: <515498.patch.46bb232f8991@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498/commits/46bb232f89916850d5b4fcd468572fe831d1cdd6
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-routing/package.nix        | 45 +++++++++++++++++++
 .../python-modules/netbox-routing/default.nix | 45 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 46 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-routing/package.nix
 delete mode 100644 pkgs/development/python-modules/netbox-routing/default.nix

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-routing/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-routing/package.nix
new file mode 100644
index 000000000000..f77ef60c6fd5
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-routing/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  pytestCheckHook,
+  python,
+  django-polymorphic,
+}:
+
+buildPythonPackage rec {
+  pname = "netbox-routing";
+  version = "0.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DanSheps";
+    repo = "netbox-routing";
+    tag = "v${version}";
+    hash = "sha256-3biANhaAi3uRtaXnAw4i6nWnHkARkkBVqyBHLXIMOdA=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+
+  pythonImportsCheck = [ "netbox_routing" ];
+
+  dependencies = [ django-polymorphic ];
+
+  meta = {
+    description = "NetBox plugin for tracking all kinds of routing information";
+    homepage = "https://github.com/DanSheps/netbox-routing";
+    changelog = "https://github.com/DanSheps/netbox-routing/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ benley ];
+  };
+}
diff --git a/pkgs/development/python-modules/netbox-routing/default.nix b/pkgs/development/python-modules/netbox-routing/default.nix
deleted file mode 100644
index f77ef60c6fd5..000000000000
--- a/pkgs/development/python-modules/netbox-routing/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  pytestCheckHook,
-  python,
-  django-polymorphic,
-}:
-
-buildPythonPackage rec {
-  pname = "netbox-routing";
-  version = "0.4.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "DanSheps";
-    repo = "netbox-routing";
-    tag = "v${version}";
-    hash = "sha256-3biANhaAi3uRtaXnAw4i6nWnHkARkkBVqyBHLXIMOdA=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-
-  pythonImportsCheck = [ "netbox_routing" ];
-
-  dependencies = [ django-polymorphic ];
-
-  meta = {
-    description = "NetBox plugin for tracking all kinds of routing information";
-    homepage = "https://github.com/DanSheps/netbox-routing";
-    changelog = "https://github.com/DanSheps/netbox-routing/releases/tag/${src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ benley ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1577be39029f..50129205a087 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11108,7 +11108,7 @@ self: super: with self; {
     callPackage ../by-name/ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix
       { };
 
-  netbox-routing = callPackage ../development/python-modules/netbox-routing { };
+  netbox-routing = callPackage ../by-name/ne/netbox_4_5/plugins/netbox-routing/package.nix { };
 
   netbox-topology-views = callPackage ../development/python-modules/netbox-topology-views { };
 
