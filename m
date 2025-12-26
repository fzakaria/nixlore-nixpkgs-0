From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lice: migrate to by-name, modernize
Date: Fri, 26 Dec 2025 15:36:22 +0000
Message-ID: <474367.patch.323437cd6d95@nixpkgs.nixlore.dev>
In-Reply-To: <474367@nixpkgs.nixlore.dev>
References: <474367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474367/commits/323437cd6d959e98f0b1995f3d6184d5979fcbcb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/lice/package.nix | 33 ++++++++++++++++++++++++++++++++
 pkgs/tools/misc/lice/default.nix | 31 ------------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 33 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/li/lice/package.nix
 delete mode 100644 pkgs/tools/misc/lice/default.nix

diff --git a/pkgs/by-name/li/lice/package.nix b/pkgs/by-name/li/lice/package.nix
new file mode 100644
index 000000000000..70cab7d98f00
--- /dev/null
+++ b/pkgs/by-name/li/lice/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "lice";
+  version = "0.6";
+  pyproject = true;
+
+  # github is missing tags
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-LZU2YPdJiepaCH/TWNrtJiuyPlJP6t1+c3a2uHL0fmo=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [ python3Packages.setuptools ]; # pkg_resources
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  meta = {
+    description = "Print license based on selection and user options";
+    homepage = "https://github.com/licenses/lice";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ swflint ];
+    platforms = lib.platforms.unix;
+    mainProgram = "lice";
+  };
+
+}
diff --git a/pkgs/tools/misc/lice/default.nix b/pkgs/tools/misc/lice/default.nix
deleted file mode 100644
index fb54089a231a..000000000000
--- a/pkgs/tools/misc/lice/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "lice";
-  version = "0.6";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0skyyirbidknfdzdvsjga8zb4ar6xpd5ilvz11dfm2a9yxh3d59d";
-  };
-
-  propagatedBuildInputs = [ setuptools ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-  meta = {
-    description = "Print license based on selection and user options";
-    homepage = "https://github.com/licenses/lice";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ swflint ];
-    platforms = lib.platforms.unix;
-    mainProgram = "lice";
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02ee980f3aab..2e91648dcb92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13836,8 +13836,6 @@ with pkgs;
     }
   );
 
-  lice = python3Packages.callPackage ../tools/misc/lice { };
-
   mysql-workbench = callPackage ../by-name/my/mysql-workbench/package.nix (
     let
       mysql = mysql80;
