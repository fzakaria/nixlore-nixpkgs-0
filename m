From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] python3Packages.netbox-contextmenus: move to package set
Date: Fri, 01 May 2026 14:49:28 +0000
Message-ID: <515498.patch.5dc17121daed@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498/commits/5dc17121daed16563dbc5a8ea47613c97556680e
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-contextmenus/package.nix   | 33 +++++++++++++++++++
 .../netbox-contextmenus/default.nix           | 33 -------------------
 pkgs/top-level/python-packages.nix            |  4 ++-
 3 files changed, 36 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix
 delete mode 100644 pkgs/development/python-modules/netbox-contextmenus/default.nix

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix
new file mode 100644
index 000000000000..080824cd5fc5
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "netbox-contextmenus";
+  version = "1.4.14";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PieterL75";
+    repo = "netbox_contextmenus";
+    tag = "v${version}";
+    hash = "sha256-YqyxZaHKXhMLDdBTAAKQsCBBSXikxBgcOvXEfa6f+0Y=";
+  };
+
+  build-system = [ setuptools ];
+
+  # pythonImportsCheck fails due to improperly configured django app
+
+  meta = {
+    description = "Netbox plugin to add context buttons to the links, making navigating less clicky";
+    homepage = "https://github.com/PieterL75/netbox_contextmenus/";
+    changelog = "https://github.com/PieterL75/netbox_contextmenus/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+}
diff --git a/pkgs/development/python-modules/netbox-contextmenus/default.nix b/pkgs/development/python-modules/netbox-contextmenus/default.nix
deleted file mode 100644
index 080824cd5fc5..000000000000
--- a/pkgs/development/python-modules/netbox-contextmenus/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-}:
-
-buildPythonPackage rec {
-  pname = "netbox-contextmenus";
-  version = "1.4.14";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "PieterL75";
-    repo = "netbox_contextmenus";
-    tag = "v${version}";
-    hash = "sha256-YqyxZaHKXhMLDdBTAAKQsCBBSXikxBgcOvXEfa6f+0Y=";
-  };
-
-  build-system = [ setuptools ];
-
-  # pythonImportsCheck fails due to improperly configured django app
-
-  meta = {
-    description = "Netbox plugin to add context buttons to the links, making navigating less clicky";
-    homepage = "https://github.com/PieterL75/netbox_contextmenus/";
-    changelog = "https://github.com/PieterL75/netbox_contextmenus/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 83a2e5645469..01a0195abfd3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11076,7 +11076,9 @@ self: super: with self; {
 
   netbox-bgp = callPackage ../by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix { };
 
-  netbox-contextmenus = callPackage ../development/python-modules/netbox-contextmenus { };
+  netbox-contextmenus =
+    callPackage ../by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix
+      { };
 
   netbox-contract = callPackage ../development/python-modules/netbox-contract { };
 
