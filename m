From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] python3Packages.netbox-attachments: move to package set
Date: Fri, 01 May 2026 14:49:26 +0000
Message-ID: <515498.patch.1de5a9a96b34@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498/commits/1de5a9a96b34c5b0b12a28c39da70fe26caef005
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-attachments/package.nix    | 47 +++++++++++++++++++
 .../netbox-attachments/default.nix            | 47 -------------------
 pkgs/top-level/python-packages.nix            |  4 +-
 3 files changed, 50 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
 delete mode 100644 pkgs/development/python-modules/netbox-attachments/default.nix

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
new file mode 100644
index 000000000000..9ee7b3642de4
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  python,
+  netbox,
+  django,
+  netaddr,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-attachments";
+  version = "11.2.1";
+  pyproject = true;
+
+  disabled = python.pythonVersion != netbox.python.pythonVersion;
+
+  src = fetchFromGitHub {
+    owner = "Kani999";
+    repo = "netbox-attachments";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vljF55gYykxHnitYoag9G8PzAxjRe4YpPmu8gGMNMd8=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    netbox
+    django
+    netaddr
+  ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_attachments" ];
+
+  meta = {
+    description = "Plugin to manage attachments for any model";
+    homepage = "https://github.com/Kani999/netbox-attachments";
+    changelog = "https://github.com/Kani999/netbox-attachments/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/development/python-modules/netbox-attachments/default.nix b/pkgs/development/python-modules/netbox-attachments/default.nix
deleted file mode 100644
index 9ee7b3642de4..000000000000
--- a/pkgs/development/python-modules/netbox-attachments/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  python,
-  netbox,
-  django,
-  netaddr,
-}:
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-attachments";
-  version = "11.2.1";
-  pyproject = true;
-
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
-  src = fetchFromGitHub {
-    owner = "Kani999";
-    repo = "netbox-attachments";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-vljF55gYykxHnitYoag9G8PzAxjRe4YpPmu8gGMNMd8=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [
-    netbox
-    django
-    netaddr
-  ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_attachments" ];
-
-  meta = {
-    description = "Plugin to manage attachments for any model";
-    homepage = "https://github.com/Kani999/netbox-attachments";
-    changelog = "https://github.com/Kani999/netbox-attachments/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 24cdff7b9640..a12156d8229d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11070,7 +11070,9 @@ self: super: with self; {
 
   netapp-ontap = callPackage ../development/python-modules/netapp-ontap { };
 
-  netbox-attachments = callPackage ../development/python-modules/netbox-attachments { };
+  netbox-attachments =
+    callPackage ../by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
+      { };
 
   netbox-bgp = callPackage ../development/python-modules/netbox-bgp { };
 
