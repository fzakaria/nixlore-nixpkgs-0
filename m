From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python3Packages.otcextensions: rename from python3Packages.python-otcextensions
Date: Sun, 02 Aug 2026 22:05:03 +0000
Message-ID: <548595.patch.d669afcaabd2@nixpkgs.nixlore.dev>
In-Reply-To: <548595@nixpkgs.nixlore.dev>
References: <548595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548595/commits/d669afcaabd2106afd0949605499fa91255f4831
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/otcextensions/default.nix  | 81 +++++++++++++++++++
 .../python-otcextensions/default.nix          | 81 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 84 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/development/python-modules/otcextensions/default.nix
 delete mode 100644 pkgs/development/python-modules/python-otcextensions/default.nix

diff --git a/pkgs/development/python-modules/otcextensions/default.nix b/pkgs/development/python-modules/otcextensions/default.nix
new file mode 100644
index 000000000000..74ed23b84ea3
--- /dev/null
+++ b/pkgs/development/python-modules/otcextensions/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mock,
+  openstacksdk,
+  osc-lib,
+  oslo-config,
+  oslo-i18n,
+  oslotest,
+  pbr,
+  prometheus-client,
+  python-novaclient,
+  python-openstackclient,
+  requests-mock,
+  setuptools,
+  stestrCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "otcextensions";
+  version = "0.34.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "opentelekomcloud";
+    repo = "python-otcextensions";
+    tag = version;
+    hash = "sha256-Kk1WmyquSZ7H52YNYEMM8woq3mYDuZ/2Ut+w0hESOzw=";
+  };
+
+  env.PBR_VERSION = version;
+
+  build-system = [
+    pbr
+    setuptools
+  ];
+
+  dependencies = [
+    openstacksdk
+    osc-lib
+    oslo-config
+    oslo-i18n
+    python-novaclient
+    python-openstackclient
+  ];
+
+  nativeCheckInputs = [
+    mock
+    oslotest
+    prometheus-client
+    requests-mock
+    stestrCheckHook
+  ];
+
+  disabledTests = [
+    # Requires networking
+    "otcextensions.tests.unit.test_stats.TestNoStats.test_no_stats"
+    "otcextensions.tests.unit.test_stats.TestStats.test_list_projects"
+    "otcextensions.tests.unit.test_stats.TestStats.test_projects"
+    "otcextensions.tests.unit.test_stats.TestStats.test_servers_error"
+    "otcextensions.tests.unit.test_stats.TestStats.test_servers_no_detail"
+    "otcextensions.tests.unit.test_stats.TestStats.test_sfsturbo_share"
+    "otcextensions.tests.unit.test_stats.TestStats.test_timeout"
+  ];
+
+  pythonImportsCheck = [
+    "otcextensions"
+    "otcextensions.common"
+    "otcextensions.osclient"
+    "otcextensions.sdk"
+  ];
+
+  meta = {
+    description = "OpenStack SDK and client extensions for Open Telekom Cloud services";
+    homepage = "https://github.com/opentelekomcloud/python-otcextensions";
+    changelog = "https://github.com/opentelekomcloud/python-otcextensions/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.openstack ];
+  };
+}
diff --git a/pkgs/development/python-modules/python-otcextensions/default.nix b/pkgs/development/python-modules/python-otcextensions/default.nix
deleted file mode 100644
index 037bd5a6c6b6..000000000000
--- a/pkgs/development/python-modules/python-otcextensions/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  mock,
-  openstacksdk,
-  osc-lib,
-  oslo-config,
-  oslo-i18n,
-  oslotest,
-  pbr,
-  prometheus-client,
-  python-novaclient,
-  python-openstackclient,
-  requests-mock,
-  setuptools,
-  stestrCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "python-otcextensions";
-  version = "0.34.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "opentelekomcloud";
-    repo = "python-otcextensions";
-    tag = version;
-    hash = "sha256-Kk1WmyquSZ7H52YNYEMM8woq3mYDuZ/2Ut+w0hESOzw=";
-  };
-
-  env.PBR_VERSION = version;
-
-  build-system = [
-    pbr
-    setuptools
-  ];
-
-  dependencies = [
-    openstacksdk
-    osc-lib
-    oslo-config
-    oslo-i18n
-    python-novaclient
-    python-openstackclient
-  ];
-
-  nativeCheckInputs = [
-    mock
-    oslotest
-    prometheus-client
-    requests-mock
-    stestrCheckHook
-  ];
-
-  disabledTests = [
-    # Requires networking
-    "otcextensions.tests.unit.test_stats.TestNoStats.test_no_stats"
-    "otcextensions.tests.unit.test_stats.TestStats.test_list_projects"
-    "otcextensions.tests.unit.test_stats.TestStats.test_projects"
-    "otcextensions.tests.unit.test_stats.TestStats.test_servers_error"
-    "otcextensions.tests.unit.test_stats.TestStats.test_servers_no_detail"
-    "otcextensions.tests.unit.test_stats.TestStats.test_sfsturbo_share"
-    "otcextensions.tests.unit.test_stats.TestStats.test_timeout"
-  ];
-
-  pythonImportsCheck = [
-    "otcextensions"
-    "otcextensions.common"
-    "otcextensions.osclient"
-    "otcextensions.sdk"
-  ];
-
-  meta = {
-    description = "OpenStack SDK and client extensions for Open Telekom Cloud services";
-    homepage = "https://github.com/opentelekomcloud/python-otcextensions";
-    changelog = "https://github.com/opentelekomcloud/python-otcextensions/releases/tag/${version}";
-    license = lib.licenses.asl20;
-    teams = [ lib.teams.openstack ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c850c453464e..ebe3ea65987f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -559,6 +559,7 @@ mapAliases {
   python-lz4 = throw "'python-lz4' has been renamed to/replaced by 'lz4'"; # Converted to throw 2025-10-29
   python-mbedtls = throw "'python-mbedtls' has been removed as it is unmaintained";
   python-openzwave = throw "python-openzwave was removed because openzwave is no longer maintained upstream. Consider using python3Packages.zwave-js-server-python"; # Added 2026-05-14
+  python-otcextensions = otcextensions; # Added 2026-07-31
   python-qt = throw "python-qt has been removed, because hard to maintain and not required by anything"; # Added 2025-01-14
   python-simple-hipchat = throw "'python-simple-hipchat' has been removed because it was broken and unmaintained"; # added 2025-08-26
   python-subunit = throw "'python-subunit' has been renamed to/replaced by 'subunit'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bd83296adaea..bf8c5d48207b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12645,6 +12645,8 @@ self: super: with self; {
 
   osxphotos = callPackage ../development/python-modules/osxphotos { };
 
+  otcextensions = callPackage ../development/python-modules/otcextensions { };
+
   otpauth = callPackage ../development/python-modules/otpauth { };
 
   ots-python = callPackage ../development/python-modules/ots-python { };
@@ -16692,8 +16694,6 @@ self: super: with self; {
 
   python-otbr-api = callPackage ../development/python-modules/python-otbr-api { };
 
-  python-otcextensions = callPackage ../development/python-modules/python-otcextensions { };
-
   python-overseerr = callPackage ../development/python-modules/python-overseerr { };
 
   python-owasp-zap-v2-4 = callPackage ../development/python-modules/python-owasp-zap-v2-4 { };
