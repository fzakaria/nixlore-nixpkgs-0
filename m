From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ibmiotf: init at 0.4.0
Date: Thu, 28 Aug 2025 06:14:37 +0000
Message-ID: <437800.patch.bb956d615fa6@nixpkgs.nixlore.dev>
In-Reply-To: <437800@nixpkgs.nixlore.dev>
References: <437800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437800/commits/bb956d615fa65618fdb5824a0e4e50e46f6f9472
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ibmiotf/default.nix        | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/ibmiotf/default.nix

diff --git a/pkgs/development/python-modules/ibmiotf/default.nix b/pkgs/development/python-modules/ibmiotf/default.nix
new file mode 100644
index 000000000000..5f68b854723e
--- /dev/null
+++ b/pkgs/development/python-modules/ibmiotf/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  iso8601,
+  pytz,
+  paho-mqtt,
+  requests,
+  requests-toolbelt,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "ibmiotf";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ibm-watson-iot";
+    repo = "iot-python";
+    tag = version;
+    hash = "sha256-/hRRYf3mY7LqZq0jq7neJRwpvgKczHNNo5bN92Rcv5M=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    iso8601
+    pytz
+    paho-mqtt
+    requests
+    requests-toolbelt
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Tests require network access and IBM Watson IoT Platform credentials
+  doCheck = false;
+
+  pythonImportsCheck = [ "ibmiotf" ];
+
+  meta = {
+    description = "Python Client for IBM Watson IoT Platform";
+    homepage = "https://github.com/ibm-watson-iot/iot-python";
+    changelog = "https://github.com/ibm-watson-iot/iot-python/releases/tag/${version}";
+    license = lib.licenses.epl10;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 843a94d16e3d..a12d6e90a199 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6850,6 +6850,8 @@ self: super: with self; {
 
   ibm-watson = callPackage ../development/python-modules/ibm-watson { };
 
+  ibmiotf = callPackage ../development/python-modules/ibmiotf { };
+
   ical = callPackage ../development/python-modules/ical { };
 
   icalendar = callPackage ../development/python-modules/icalendar { };
