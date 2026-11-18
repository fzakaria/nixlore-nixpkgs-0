From: "Jakob Lechner" <mail@jalr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.paho-mqtt_1: drop
Date: Wed, 18 Nov 2026 19:20:22 +0000
Message-ID: <590030.patch.670cb3680e3e@nixpkgs.nixlore.dev>
In-Reply-To: <590030@nixpkgs.nixlore.dev>
References: <590030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590030/commits/670cb3680e3ecbbc047cb5fdb2868c616a7e2a30
X-GitHub-Login: jalr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No remaining consumers: esphome 2026.11.0 requires paho-mqtt 2.x and now uses the default `paho-mqtt` (already at 2.2.0).
---
 .../python-modules/paho-mqtt/1.nix            | 67 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/development/python-modules/paho-mqtt/1.nix

diff --git a/pkgs/development/python-modules/paho-mqtt/1.nix b/pkgs/development/python-modules/paho-mqtt/1.nix
deleted file mode 100644
index 646b60ba672b..000000000000
--- a/pkgs/development/python-modules/paho-mqtt/1.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  buildPythonPackage,
-  esphome,
-  fetchFromGitHub,
-  lib,
-  pytestCheckHook,
-  setuptools,
-}:
-
-let
-  testing = fetchFromGitHub {
-    owner = "eclipse-paho";
-    repo = "paho.mqtt.testing";
-    rev = "a4dc694010217b291ee78ee13a6d1db812f9babd";
-    hash = "sha256-SQoNdkWMjnasPjpXQF2yV97MUra8gb27pc3rNoA8Rjw=";
-  };
-in
-buildPythonPackage (finalAttrs: {
-  pname = "paho-mqtt";
-  version = "1.6.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "eclipse-paho";
-    repo = "paho.mqtt.python";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-9nH6xROVpmI+iTKXfwv2Ar1PAmWbEunI3HO0pZyK6Rg=";
-  };
-
-  build-system = [ setuptools ];
-
-  pythonImportsCheck = [ "paho.mqtt" ];
-
-  doCheck = false;
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  preCheck = ''
-    ln -s ${testing} paho.mqtt.testing
-
-    # paho.mqtt not in top-level dir to get caught by this
-    export PYTHONPATH=".:$PYTHONPATH"
-  '';
-
-  disabledTests = [
-    # Fails during teardown
-    # RuntimeError: Client 01-zero-length-clientid.py exited with code None, expected 0
-    "test_01_zero_length_clientid"
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  passthru = {
-    # bulk updater uses wrong tag
-    skipBulkUpdate = true;
-  };
-
-  meta = {
-    changelog = "https://github.com/eclipse-paho/paho.mqtt.python/blob/${finalAttrs.src.tag}/ChangeLog.txt";
-    description = "MQTT version 5.0/3.1.1 client class";
-    homepage = "https://eclipse.org/paho";
-    license = lib.licenses.epl20;
-    inherit (esphome.meta) maintainers;
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1bb8e1e7d05d..78fd3ae9a202 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -516,6 +516,7 @@ mapAliases {
   orderedset = throw "orderedset has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   orm = throw "orm has been removed as it is unmaintained"; # added 2025-08-27
   otr = warnAlias "otr has been renamed to python3-otr" python3-otr; # Added 2026-07-26
+  paho-mqtt_1 = throw "'paho-mqtt_1' has been removed, as it was unused"; # Added 2026-11-19
   paho-mqtt_2 = throw "'paho-mqtt_2' has been renamed to/replaced by 'paho-mqtt'"; # Converted to throw 2025-10-29
   pam = throw "'pam' has been renamed to/replaced by 'python-pam'"; # Converted to throw 2025-10-29
   pandas-ta = throw "pandas-ta has been removed: abandoned upstream"; # added 2026-07-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6e9c78145011..70fb3c9404e7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13353,8 +13353,6 @@ self: super: with self; {
 
   paho-mqtt = callPackage ../development/python-modules/paho-mqtt/default.nix { };
 
-  paho-mqtt_1 = callPackage ../development/python-modules/paho-mqtt/1.nix { };
-
   paintcompiler = callPackage ../development/python-modules/paintcompiler { };
 
   pajgps-api = callPackage ../development/python-modules/pajgps-api { };
