From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.zaproxy: renamed from python-owasp-zap-v2-4
Date: Thu, 20 Aug 2026 00:02:35 +0000
Message-ID: <554529.patch.efd354c6450c@nixpkgs.nixlore.dev>
In-Reply-To: <554529@nixpkgs.nixlore.dev>
References: <554529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554529/commits/efd354c6450c63f8c60d54df3691e3fed18119a7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-owasp-zap-v2-4/default.nix         | 46 ----------------
 .../python-modules/zaproxy/default.nix        | 52 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 55 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-owasp-zap-v2-4/default.nix
 create mode 100644 pkgs/development/python-modules/zaproxy/default.nix

diff --git a/pkgs/development/python-modules/python-owasp-zap-v2-4/default.nix b/pkgs/development/python-modules/python-owasp-zap-v2-4/default.nix
deleted file mode 100644
index 1efa97d2bc8e..000000000000
--- a/pkgs/development/python-modules/python-owasp-zap-v2-4/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-  pyhamcrest,
-  pytestCheckHook,
-  requests,
-  requests-mock,
-  six,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "python-owasp-zap-v2-4";
-  version = "0.6.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "zaproxy";
-    repo = "zap-api-python";
-    tag = finalAttrs.version;
-    hash = "sha256-a0F6asx8Dl1T/OqNhHukHRbq+LUqsl3im+y1k096pfE=";
-  };
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    requests
-    six
-  ];
-
-  nativeCheckInputs = [
-    pyhamcrest
-    pytestCheckHook
-    requests-mock
-  ];
-
-  pythonImportsCheck = [ "zapv2" ];
-
-  meta = {
-    description = "Python library to access the OWASP ZAP API";
-    homepage = "https://github.com/zaproxy/zap-api-python";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/development/python-modules/zaproxy/default.nix b/pkgs/development/python-modules/zaproxy/default.nix
new file mode 100644
index 000000000000..9765b308c3ee
--- /dev/null
+++ b/pkgs/development/python-modules/zaproxy/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  poetry-core,
+  pyhamcrest,
+  pytestCheckHook,
+  requests-mock,
+  requests,
+  six,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "zaproxy";
+  version = "0.6.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "zaproxy";
+    repo = "zap-api-python";
+    tag = finalAttrs.version;
+    hash = "sha256-a0F6asx8Dl1T/OqNhHukHRbq+LUqsl3im+y1k096pfE=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    requests
+    six
+  ];
+
+  nativeCheckInputs = [
+    pyhamcrest
+    pytestCheckHook
+    requests-mock
+  ];
+
+  pythonImportsCheck = [ "zapv2" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ZAP Python API";
+    homepage = "https://github.com/zaproxy/zap-api-python";
+    changelog = "https://github.com/zaproxy/zap-api-python/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9b182d44284c..3698fe6efc0c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -587,6 +587,7 @@ mapAliases {
   python-mbedtls = throw "'python-mbedtls' has been removed as it is unmaintained";
   python-openzwave = throw "python-openzwave was removed because openzwave is no longer maintained upstream. Consider using python3Packages.zwave-js-server-python"; # Added 2026-05-14
   python-otcextensions = otcextensions; # Added 2026-07-31
+  python-owasp-zap-v2-4 = zaproxy; # Added 2026-08-20
   python-qt = throw "python-qt has been removed, because hard to maintain and not required by anything"; # Added 2025-01-14
   python-simple-hipchat = throw "'python-simple-hipchat' has been removed because it was broken and unmaintained"; # added 2025-08-26
   python-subunit = throw "'python-subunit' has been renamed to/replaced by 'subunit'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d4b22b24d87e..0492a6bbc13a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17039,8 +17039,6 @@ self: super: with self; {
 
   python-overseerr = callPackage ../development/python-modules/python-overseerr { };
 
-  python-owasp-zap-v2-4 = callPackage ../development/python-modules/python-owasp-zap-v2-4 { };
-
   python-oxmsg = callPackage ../development/python-modules/python-oxmsg { };
 
   python-packer = callPackage ../development/python-modules/python-packer { };
@@ -22922,6 +22920,8 @@ self: super: with self; {
 
   zapf = callPackage ../development/python-modules/zapf { };
 
+  zaproxy = callPackage ../development/python-modules/zaproxy { };
+
   zarr = callPackage ../development/python-modules/zarr { };
 
   zbar = callPackage ../development/python-modules/zbar { };
