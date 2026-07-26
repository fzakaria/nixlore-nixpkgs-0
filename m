From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.data-password-entropy: rename from password-entropy
Date: Sun, 26 Jul 2026 23:30:34 +0000
Message-ID: <546116.patch.6ab5cc752056@nixpkgs.nixlore.dev>
In-Reply-To: <546116@nixpkgs.nixlore.dev>
References: <546116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546116/commits/6ab5cc7520564f3c76a4f606bfc57a893bdfe116
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../data-password-entropy/default.nix         | 39 +++++++++++++++++++
 .../password-entropy/default.nix              | 39 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 42 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/development/python-modules/data-password-entropy/default.nix
 delete mode 100644 pkgs/development/python-modules/password-entropy/default.nix

diff --git a/pkgs/development/python-modules/data-password-entropy/default.nix b/pkgs/development/python-modules/data-password-entropy/default.nix
new file mode 100644
index 000000000000..afc7fd15c4c8
--- /dev/null
+++ b/pkgs/development/python-modules/data-password-entropy/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "data-password-entropy";
+  version = "1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "alistratov";
+    repo = "password-entropy-py";
+    tag = version;
+    hash = "sha256-w721Y/zRMH3fsU0XtaGSDoj1GKqOW/IOGUfimoq4r2E=";
+  };
+
+  build-system = [
+    flit-core
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "data_password_entropy"
+  ];
+
+  meta = {
+    description = "Calculate password strength";
+    homepage = "https://github.com/alistratov/password-entropy-py";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/development/python-modules/password-entropy/default.nix b/pkgs/development/python-modules/password-entropy/default.nix
deleted file mode 100644
index 2416d0e3d837..000000000000
--- a/pkgs/development/python-modules/password-entropy/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  flit-core,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "password-entropy";
-  version = "1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "alistratov";
-    repo = "password-entropy-py";
-    tag = version;
-    hash = "sha256-w721Y/zRMH3fsU0XtaGSDoj1GKqOW/IOGUfimoq4r2E=";
-  };
-
-  build-system = [
-    flit-core
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [
-    "data_password_entropy"
-  ];
-
-  meta = {
-    description = "Calculate password strength";
-    homepage = "https://github.com/alistratov/password-entropy-py";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ ethancedwards8 ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1a01040d400f..bc7fe3220fd8 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -429,6 +429,7 @@ mapAliases {
   pam = throw "'pam' has been renamed to/replaced by 'python-pam'"; # Converted to throw 2025-10-29
   pandas-ta = throw "pandas-ta has been removed: abandoned upstream"; # added 2026-07-20
   paramz = throw "'paramz' has been removed as it is incompatible with Numpy 2"; # added 2025-11-10
+  password-entropy = warnAlias "'password-entropy' has been renamed to 'data-password-entropy'" data-password-entropy; # Added 2026-07-26
   PasteDeploy = throw "'PasteDeploy' has been renamed to/replaced by 'pastedeploy'"; # Converted to throw 2025-10-29
   patator = throw "'patator' has been removed as it was dependant on removed packages and broken"; # Added 2025-12-30
   pathpy = throw "'pathpy' has been renamed to/replaced by 'path'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b5a87b09493..54b319718de2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3962,6 +3962,8 @@ self: super: with self; {
 
   data-grand-lyon-ha = callPackage ../development/python-modules/data-grand-lyon-ha { };
 
+  data-password-entropy = callPackage ../development/python-modules/data-password-entropy { };
+
   databackend = callPackage ../development/python-modules/databackend { };
 
   databases = callPackage ../development/python-modules/databases { };
@@ -12851,8 +12853,6 @@ self: super: with self; {
 
   passlib = callPackage ../development/python-modules/passlib { };
 
-  password-entropy = callPackage ../development/python-modules/password-entropy { };
-
   paste = callPackage ../development/python-modules/paste { };
 
   pastedeploy = callPackage ../development/python-modules/pastedeploy { };
