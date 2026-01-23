From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/28] python3Packages.aioblescan: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:38 +0000
Message-ID: <482889.patch.a3cfba034ddb@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/a3cfba034ddb3c9db81e7a1279e3801e078a05df
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aioblescan/package.nix        |  4 +++
 pkgs/by-name/ai/aioblescan/unwrapped.nix      | 32 +++++++++++++++++++
 .../python-modules/aioblescan/default.nix     | 32 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 37 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/ai/aioblescan/package.nix
 create mode 100644 pkgs/by-name/ai/aioblescan/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/aioblescan/default.nix

diff --git a/pkgs/by-name/ai/aioblescan/package.nix b/pkgs/by-name/ai/aioblescan/package.nix
new file mode 100644
index 000000000000..819a0b96d27a
--- /dev/null
+++ b/pkgs/by-name/ai/aioblescan/package.nix
@@ -0,0 +1,4 @@
+{
+  python3Packages,
+}:
+python3Packages.toPythonApplication python3Packages.aioblescan
diff --git a/pkgs/by-name/ai/aioblescan/unwrapped.nix b/pkgs/by-name/ai/aioblescan/unwrapped.nix
new file mode 100644
index 000000000000..1de147641d4b
--- /dev/null
+++ b/pkgs/by-name/ai/aioblescan/unwrapped.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "aioblescan";
+  version = "0.2.14";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "frawau";
+    repo = "aioblescan";
+    tag = version;
+    hash = "sha256-JeA9jX566OSRiejdnlifbcNGm0J0C+xzA6zXDUyZ6jc=";
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "aioblescan" ];
+
+  meta = {
+    description = "Library to listen for BLE advertized packets";
+    mainProgram = "aioblescan";
+    homepage = "https://github.com/frawau/aioblescan";
+    changelog = "https://github.com/frawau/aioblescan/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/aioblescan/default.nix b/pkgs/development/python-modules/aioblescan/default.nix
deleted file mode 100644
index 1de147641d4b..000000000000
--- a/pkgs/development/python-modules/aioblescan/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "aioblescan";
-  version = "0.2.14";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "frawau";
-    repo = "aioblescan";
-    tag = version;
-    hash = "sha256-JeA9jX566OSRiejdnlifbcNGm0J0C+xzA6zXDUyZ6jc=";
-  };
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "aioblescan" ];
-
-  meta = {
-    description = "Library to listen for BLE advertized packets";
-    mainProgram = "aioblescan";
-    homepage = "https://github.com/frawau/aioblescan";
-    changelog = "https://github.com/frawau/aioblescan/releases/tag/${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef4fc1bf8952..4352662f85d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -979,8 +979,6 @@ with pkgs;
 
   libdislocator = callPackage ../tools/security/aflplusplus/libdislocator.nix { };
 
-  aioblescan = with python3Packages; toPythonApplication aioblescan;
-
   inherit (recurseIntoAttrs (callPackage ../tools/package-management/akku { }))
     akku
     akkuPackages
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0beb8bc76847..fe2dbb8b794e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -230,7 +230,7 @@ self: super: with self; {
 
   aiobiketrax = callPackage ../development/python-modules/aiobiketrax { };
 
-  aioblescan = callPackage ../development/python-modules/aioblescan { };
+  aioblescan = callPackage ../by-name/ai/aioblescan/unwrapped.nix { };
 
   aioboto3 = callPackage ../development/python-modules/aioboto3 { };
 
