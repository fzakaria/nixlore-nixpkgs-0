From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.smarthings-local: init at 0.1.3
Date: Sat, 08 Aug 2026 20:21:15 +0000
Message-ID: <550590.patch.8ee6af2e4b3a@nixpkgs.nixlore.dev>
In-Reply-To: <550590@nixpkgs.nixlore.dev>
References: <550590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550590/commits/8ee6af2e4b3a5938c7797679b000dba488a93287
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/QuiteYellow/SmartThings-Local

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 619de6ae7321630899d1393fc88ed8518bf2325f)
---
 .../smartthings-local/default.nix             | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/smartthings-local/default.nix

diff --git a/pkgs/development/python-modules/smartthings-local/default.nix b/pkgs/development/python-modules/smartthings-local/default.nix
new file mode 100644
index 000000000000..92795a69e960
--- /dev/null
+++ b/pkgs/development/python-modules/smartthings-local/default.nix
@@ -0,0 +1,60 @@
+{
+  buildPythonPackage,
+  cbor2,
+  fetchFromGitHub,
+  git,
+  hatch-vcs,
+  hatchling,
+  lib,
+  nix-update-script,
+  pyopenssl,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "smartthings-local";
+  version = "0.1.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "QuiteYellow";
+    repo = "SmartThings-Local";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HR9S4QE4gp3JxLAFHaPeSqzcP4HPShO1FAgEuQis7AA=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    cbor2
+    pyopenssl
+  ];
+
+  nativeCheckInputs = [
+    git
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # import can't find pyopenssl for some reason
+    "test_smartthings_local_imports_without_mqtt_demo_present"
+  ];
+
+  pythonImportsCheck = [
+    "smartthings_local"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Local control of Samsung SmartThings appliances over cert-authenticated CoAP-DTLS. No cloud! Python library + Home Assistant MQTT bridge demo";
+    homepage = "https://github.com/QuiteYellow/SmartThings-Local";
+    changelog = "https://github.com/QuiteYellow/SmartThings-Local/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Scrumplex ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f865c268a02..aacf0d187cb4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18157,6 +18157,8 @@ self: super: with self; {
 
   smarthab = callPackage ../development/python-modules/smarthab { };
 
+  smartthings-local = callPackage ../development/python-modules/smartthings-local { };
+
   smartypants = callPackage ../development/python-modules/smartypants { };
 
   smbprotocol = callPackage ../development/python-modules/smbprotocol { };
