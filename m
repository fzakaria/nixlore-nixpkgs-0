From: "stamnostomp" <stamno@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-vpn: update to latest versions
Date: Wed, 09 Sep 2026 19:33:12 +0000
Message-ID: <561708.patch.1c19b053b6bc@nixpkgs.nixlore.dev>
In-Reply-To: <561708@nixpkgs.nixlore.dev>
References: <561708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561708/commits/1c19b053b6bce3e8a57c12c924621f5a881cc59a
X-GitHub-Login: stamnostomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-vpn/linux.nix                | 10 +++++++---
 .../python-modules/proton-core/default.nix          |  4 ++--
 .../python-modules/proton-vpn-api-core/default.nix  | 13 +++++++++++--
 .../python-modules/proton-vpn-daemon/default.nix    |  4 ++--
 4 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/proton-vpn/linux.nix b/pkgs/by-name/pr/proton-vpn/linux.nix
index 48ff8f371143..7bd72e072c69 100644
--- a/pkgs/by-name/pr/proton-vpn/linux.nix
+++ b/pkgs/by-name/pr/proton-vpn/linux.nix
@@ -3,6 +3,7 @@
   meta,
   python3Packages,
   fetchFromGitHub,
+  gettext,
   gobject-introspection,
   libappindicator,
   libayatana-appindicator,
@@ -14,17 +15,19 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "proton-vpn";
-  version = "4.16.5";
+  version = "4.18.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-gtk-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wClBUF5bz+bVt9w7LQGfU3mKnEtgax8GXnGNyH2/obU=";
+    hash = "sha256-2RP1BrqmiCavi2P1qFHnW2fEHA66GzHqw3G6EWxnnxs=";
   };
 
   nativeBuildInputs = [
+    # Compiles the application's .po translation files
+    gettext
     # Needed for the NM namespace
     gobject-introspection
     wrapGAppsHook4
@@ -50,7 +53,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     proton-core
     proton-keyring-linux
     proton-vpn-api-core
-    proton-vpn-local-agent
     pycairo
     pygobject3
   ];
@@ -83,6 +85,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ]);
 
   disabledTestPaths = [
+    # Segmentation fault while creating GTK demo screens in a headless build
+    "tests/unit/demo"
     # Segmentation fault during widgets tests
     "tests/unit/widgets"
     # Segmentation fault during GObject signal test
diff --git a/pkgs/development/python-modules/proton-core/default.nix b/pkgs/development/python-modules/proton-core/default.nix
index 3fb26e3c84af..a3c60299af29 100644
--- a/pkgs/development/python-modules/proton-core/default.nix
+++ b/pkgs/development/python-modules/proton-core/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "proton-core";
-  version = "0.7.0";
+  version = "0.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "python-proton-core";
     tag = "v${version}";
-    hash = "sha256-ZT/LkppzeEDGs9aOCx561fA1EgAShPCnMs8c05mgF0k=";
+    hash = "sha256-WTxFGua0OhgqsxgZJUI3M+WvUeYF9MsYVIa6Us7UfZ0=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
index bc286d401c03..4d7564a84a67 100644
--- a/pkgs/development/python-modules/proton-vpn-api-core/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "proton-vpn-api-core";
-  version = "5.2.5";
+  version = "5.5.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "python-proton-vpn-api-core";
     rev = "v${version}";
-    hash = "sha256-OGbms0FP0UjHjqvzlFpJIZo3bPFirVcwtVgvAvA9QZA=";
+    hash = "sha256-X2oUeeFSyKw0R2pJTthESofTW4voZ8V669mliYZMsl4=";
   };
 
   postPatch = ''
@@ -114,6 +114,15 @@ buildPythonPackage rec {
     "test_ensure_configuration_file_is_deleted"
   ];
 
+  disabledTestPaths = [
+    # Require the Rust extension `proton.vpn.platform`, which upstream's
+    # Python build does not produce.
+    "tests/python/binary_status"
+    "tests/python/local_agent"
+    "tests/python/test_logging.py"
+    "tests/python/test_modules_exist.py"
+  ];
+
   meta = {
     description = "Acts as a facade to the other Proton VPN components, exposing a uniform API to the available Proton VPN services";
     homepage = "https://github.com/ProtonVPN/python-proton-vpn-api-core";
diff --git a/pkgs/development/python-modules/proton-vpn-daemon/default.nix b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
index eeee850659eb..85547f38d4fe 100644
--- a/pkgs/development/python-modules/proton-vpn-daemon/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "proton-vpn-daemon";
-  version = "0.13.6";
+  version = "0.13.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-daemon";
     tag = "v${version}";
-    hash = "sha256-HlRxTBLiuboKvMTL3NgX7i/fMBvJqIB4O12tJX1Lv9U=";
+    hash = "sha256-0aHY0aYgEf2OWGcH8ugJSH7viJ9zdf/wTgeb5nkxj6g=";
   };
 
   build-system = [
