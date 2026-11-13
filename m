From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mqtt-exporter: fix build, use python3Packages
Date: Fri, 13 Nov 2026 16:25:49 +0000
Message-ID: <587753.patch.01906356bd61@nixpkgs.nixlore.dev>
In-Reply-To: <587753@nixpkgs.nixlore.dev>
References: <587753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587753/commits/01906356bd61a53267646406d67a5ab7a3f99c9b
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch patch that updates the paho-mqtt dependency to the latest version
(which matches the version in nixpkgs) to fix the build failure [0].

Also switch from python3.pkgs to python3Packages.

ZHF: https://github.com/NixOS/nixpkgs/issues/584347

[0]: https://hydra.nixos.org/build/353188024
---
 pkgs/by-name/mq/mqtt-exporter/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mq/mqtt-exporter/package.nix b/pkgs/by-name/mq/mqtt-exporter/package.nix
index 5ccf8c0798fa..ebddd2b061d7 100644
--- a/pkgs/by-name/mq/mqtt-exporter/package.nix
+++ b/pkgs/by-name/mq/mqtt-exporter/package.nix
@@ -1,10 +1,11 @@
 {
   lib,
   fetchFromGitHub,
-  python3,
+  fetchpatch2,
+  python3Packages,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mqtt-exporter";
   version = "1.12.1";
   pyproject = true;
@@ -16,16 +17,26 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-cCVbvO1+69zIxbGGW7p3YTbDQgSU41uVR7M3jOHaqO8=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  patches = [
+    # https://github.com/kpetremann/mqtt-exporter/pull/135
+    # Updates the paho-mqtt dependency to the latest version (which matches the
+    # version in nixpkgs).
+    (fetchpatch2 {
+      url = "https://github.com/kpetremann/mqtt-exporter/commit/3b92d1b1bc20c468dbfa7522987acd1216a9fc62.patch";
+      hash = "sha256-hNCiSXPfHmDbtBuPXs0BjB8mztRIdBVJbj1Yz28Khm8=";
+    })
+  ];
+
+  build-system = with python3Packages; [ setuptools ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     paho-mqtt
     prometheus-client
   ];
 
   pythonRelaxDeps = [ "prometheus-client" ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3Packages; [
     pytest-mock
     pytestCheckHook
   ];
