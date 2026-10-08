From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pbar2: rename from pbar
Date: Thu, 08 Oct 2026 20:25:37 +0000
Message-ID: <571863.patch.ce03fa12c299@nixpkgs.nixlore.dev>
In-Reply-To: <571863@nixpkgs.nixlore.dev>
References: <571863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571863/commits/ce03fa12c2991fac475848d86011585f40fe9250
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is distributed as `PBar2`, so move it to match its pname and
keep `pbar` as an alias.

Assisted-by: claude-opus-5-5
---
 .../python-modules/pbar/default.nix           | 29 -------------------
 .../python-modules/pbar2/default.nix          | 29 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 31 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pbar/default.nix
 create mode 100644 pkgs/development/python-modules/pbar2/default.nix

diff --git a/pkgs/development/python-modules/pbar/default.nix b/pkgs/development/python-modules/pbar/default.nix
deleted file mode 100644
index 99bf51ddb320..000000000000
--- a/pkgs/development/python-modules/pbar/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "pbar2";
-  version = "2.2.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "darvil82";
-    repo = "PBar";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-FsEjfusk8isOD52xkjndGQdVC8Vc7N3spLLWQTi3Svc=";
-  };
-
-  build-system = [ setuptools ];
-  pythonImportsCheck = [ "pbar" ];
-
-  meta = {
-    description = "Display customizable progress bars on the terminal easily";
-    license = lib.licenses.mit;
-    homepage = "https://darvil82.github.io/PBar";
-    maintainers = with lib.maintainers; [ sigmanificient ];
-  };
-})
diff --git a/pkgs/development/python-modules/pbar2/default.nix b/pkgs/development/python-modules/pbar2/default.nix
new file mode 100644
index 000000000000..99bf51ddb320
--- /dev/null
+++ b/pkgs/development/python-modules/pbar2/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pbar2";
+  version = "2.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "darvil82";
+    repo = "PBar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FsEjfusk8isOD52xkjndGQdVC8Vc7N3spLLWQTi3Svc=";
+  };
+
+  build-system = [ setuptools ];
+  pythonImportsCheck = [ "pbar" ];
+
+  meta = {
+    description = "Display customizable progress bars on the terminal easily";
+    license = lib.licenses.mit;
+    homepage = "https://darvil82.github.io/PBar";
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 31524010dae4..64d1e12741ee 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -488,6 +488,7 @@ mapAliases {
   PasteDeploy = throw "'PasteDeploy' has been renamed to/replaced by 'pastedeploy'"; # Converted to throw 2025-10-29
   patator = throw "'patator' has been removed as it was dependant on removed packages and broken"; # Added 2025-12-30
   pathpy = throw "'pathpy' has been renamed to/replaced by 'path'"; # Converted to throw 2025-10-29
+  pbar = pbar2; # added 2026-10-08
   pcbnew-transition = throw "'pcbnew-transition' has been renamed to/replaced by 'pcbnewtransition'"; # Converted to throw 2025-10-29
   pcbnewtransition = throw "'pcbnewtransition' has been removed as it is unmaintained and incompatible with KiCad 10+"; # Added 2026-08-30
   pdfminer = throw "'pdfminer' has been renamed to/replaced by 'pdfminer-six'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee036578c4a5..d497b4e23b0c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13324,7 +13324,7 @@ self: super: with self; {
 
   paypalrestsdk = callPackage ../development/python-modules/paypalrestsdk { };
 
-  pbar = callPackage ../development/python-modules/pbar { };
+  pbar2 = callPackage ../development/python-modules/pbar2 { };
 
   pbkdf2 = callPackage ../development/python-modules/pbkdf2 { };
 
