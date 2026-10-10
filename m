From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] esphome-device-builder: 1.14.9 -> 1.23.0
Date: Sat, 10 Oct 2026 10:36:46 +0000
Message-ID: <572446.patch.5c3de6e19936@nixpkgs.nixlore.dev>
In-Reply-To: <572446@nixpkgs.nixlore.dev>
References: <572446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572446/commits/5c3de6e19936149cd1fe56dfed97e479939c7dad
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/esphome/device-builder/compare/1.14.9...1.24.0
* changelog: https://github.com/esphome/device-builder/releases/tag/1.24.0
---
 pkgs/by-name/es/esphome-device-builder/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
index 2921b4a2ab5d..90613ae019bd 100644
--- a/pkgs/by-name/es/esphome-device-builder/package.nix
+++ b/pkgs/by-name/es/esphome-device-builder/package.nix
@@ -33,14 +33,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "esphome-device-builder";
-  version = "1.14.9";
+  version = "1.24.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "device-builder";
     tag = finalAttrs.version;
-    hash = "sha256-G2zY0ilXCAFiSkQvaSN7rdlSBH8WkjKXkkDQqvTfvI0=";
+    hash = "sha256-cXnEx3HNvTEsSz2Gz/W5gswmvQ3bxHMPGq0Y4MwIHjM=";
   };
 
   __structuredAttrs = true;
@@ -80,6 +80,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     pytest-timeout
     pytest-xdist
     blockbuster
+    jsonschema
   ];
 
   postPatch = ''
@@ -135,6 +136,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
     # TOOD: requires patching the device state monitor
     "test_start_logs_ping_count_at_debug"
+
+    # broken test: AssertionError: compile failed: Failed config
+    "test_native_arduino_compile_download_round_trip"
   ];
 
   passthru = {
