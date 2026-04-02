From: "justinwoo" <moomoowoo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.launchdarkly-eventsource, python3Packages.launchdarkly-server-sdk: init at 1.5.1, 9.15.0
Date: Thu, 02 Apr 2026 12:37:07 +0000
Message-ID: <506004.patch.f82976343cf3@nixpkgs.nixlore.dev>
In-Reply-To: <506004@nixpkgs.nixlore.dev>
References: <506004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506004/commits/f82976343cf3a68fa8f5ac89cd0f469be1f8cdfd
X-GitHub-Login: justinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../launchdarkly-eventsource/default.nix      | 41 ++++++++++++++
 .../launchdarkly-server-sdk/default.nix       | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 3 files changed, 98 insertions(+)
 create mode 100644 pkgs/development/python-modules/launchdarkly-eventsource/default.nix
 create mode 100644 pkgs/development/python-modules/launchdarkly-server-sdk/default.nix

diff --git a/pkgs/development/python-modules/launchdarkly-eventsource/default.nix b/pkgs/development/python-modules/launchdarkly-eventsource/default.nix
new file mode 100644
index 000000000000..e524ac9e363c
--- /dev/null
+++ b/pkgs/development/python-modules/launchdarkly-eventsource/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  urllib3,
+
+  # tests
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "launchdarkly-eventsource";
+  version = "1.5.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    pname = "launchdarkly_eventsource";
+    inherit version;
+    hash = "sha256-8SL4CzbbbqGrIK9iyCuLJmhoIlm0FQU8lEAN1sB5Iqc=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ urllib3 ];
+
+  pythonImportsCheck = [ "ld_eventsource" ];
+
+  meta = {
+    description = "LaunchDarkly SSE client for Python";
+    homepage = "https://github.com/launchdarkly/python-eventsource";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/launchdarkly-server-sdk/default.nix b/pkgs/development/python-modules/launchdarkly-server-sdk/default.nix
new file mode 100644
index 000000000000..dfa60833a4a0
--- /dev/null
+++ b/pkgs/development/python-modules/launchdarkly-server-sdk/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  certifi,
+  expiringdict,
+  launchdarkly-eventsource,
+  pyrfc3339,
+  semver,
+  urllib3,
+
+  # tests
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "launchdarkly-server-sdk";
+  version = "9.15.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    pname = "launchdarkly_server_sdk";
+    inherit version;
+    hash = "sha256-8xRBt0vBppw4HbV8MxFlCeQHomEmKK1t/wp9uznVAgs=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    certifi
+    expiringdict
+    launchdarkly-eventsource
+    pyrfc3339
+    semver
+    urllib3
+  ];
+
+  pythonImportsCheck = [ "ldclient" ];
+
+  meta = {
+    description = "LaunchDarkly Server-side SDK for Python";
+    homepage = "https://github.com/launchdarkly/python-server-sdk";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd93bc07c70d..91684168fe29 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8513,6 +8513,10 @@ self: super: with self; {
 
   latexrestricted = callPackage ../development/python-modules/latexrestricted { };
 
+  launchdarkly-eventsource = callPackage ../development/python-modules/launchdarkly-eventsource { };
+
+  launchdarkly-server-sdk = callPackage ../development/python-modules/launchdarkly-server-sdk { };
+
   launchpadlib = callPackage ../development/python-modules/launchpadlib { };
 
   laundrify-aio = callPackage ../development/python-modules/laundrify-aio { };
