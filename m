From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] python3Packages.netbox-dns: move to package set
Date: Fri, 01 May 2026 14:49:30 +0000
Message-ID: <515498.patch.2e457de07665@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498/commits/2e457de07665389695b65447ee5f4e69bb12f678
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox_4_5/plugins/netbox-dns/package.nix | 36 +++++++++++++++++++
 .../python-modules/netbox-dns/default.nix     | 36 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 37 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-dns/package.nix
 delete mode 100644 pkgs/development/python-modules/netbox-dns/default.nix

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-dns/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-dns/package.nix
new file mode 100644
index 000000000000..9c9ed79f7e51
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-dns/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  dnspython,
+}:
+buildPythonPackage rec {
+  pname = "netbox-plugin-dns";
+  version = "1.5.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "peteeckel";
+    repo = "netbox-plugin-dns";
+    tag = version;
+    hash = "sha256-IV7/YQ/IhoKH9JJU4eZwmSrj3zB9nRcqko8HA1gtMgg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    dnspython
+  ];
+
+  # pythonImportsCheck fails due to improperly configured django app
+
+  meta = {
+    description = "Netbox plugin for managing DNS data";
+    homepage = "https://github.com/peteeckel/netbox-plugin-dns";
+    changelog = "https://github.com/peteeckel/netbox-plugin-dns/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+}
diff --git a/pkgs/development/python-modules/netbox-dns/default.nix b/pkgs/development/python-modules/netbox-dns/default.nix
deleted file mode 100644
index 9c9ed79f7e51..000000000000
--- a/pkgs/development/python-modules/netbox-dns/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  dnspython,
-}:
-buildPythonPackage rec {
-  pname = "netbox-plugin-dns";
-  version = "1.5.8";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "peteeckel";
-    repo = "netbox-plugin-dns";
-    tag = version;
-    hash = "sha256-IV7/YQ/IhoKH9JJU4eZwmSrj3zB9nRcqko8HA1gtMgg=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    dnspython
-  ];
-
-  # pythonImportsCheck fails due to improperly configured django app
-
-  meta = {
-    description = "Netbox plugin for managing DNS data";
-    homepage = "https://github.com/peteeckel/netbox-plugin-dns";
-    changelog = "https://github.com/peteeckel/netbox-plugin-dns/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b20093bbc8e7..b019f01f1671 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11082,7 +11082,7 @@ self: super: with self; {
 
   netbox-contract = callPackage ../by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix { };
 
-  netbox-dns = callPackage ../development/python-modules/netbox-dns { };
+  netbox-dns = callPackage ../by-name/ne/netbox_4_5/plugins/netbox-dns/package.nix { };
 
   netbox-documents = callPackage ../development/python-modules/netbox-documents { };
 
