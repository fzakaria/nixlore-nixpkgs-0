From: "Jakob Lechner" <mail@jalr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] esphome: 2026.10.2 -> 2026.11.0
Date: Wed, 18 Nov 2026 19:20:21 +0000
Message-ID: <590030.patch.329f805cc5be@nixpkgs.nixlore.dev>
In-Reply-To: <590030@nixpkgs.nixlore.dev>
References: <590030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590030/commits/329f805cc5bee4c48f19532990cc52f7bed247ba
X-GitHub-Login: jalr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 * diff: [esphome/esphome@2026.10.2...2026.11.0](https://github.com/esphome/esphome/compare/2026.10.2...2026.11.0)
 * changelog: https://github.com/esphome/esphome/releases/tag/2026.11.0
---
 pkgs/by-name/es/esphome/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 8085bf4c7507..20f39b421573 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -15,23 +15,18 @@
 }:
 
 let
-  python = python3Packages.python.override {
-    self = python;
-    packageOverrides = self: super: {
-      paho-mqtt = self.paho-mqtt_1;
-    };
-  };
+  python = python3Packages.python;
 in
-python.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "esphome";
-  version = "2026.10.2";
+  version = "2026.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "esphome";
     tag = finalAttrs.version;
-    hash = "sha256-DMz0dy8mYUglNP036EwVfPr6A0gIoA/YAk80+hhAwfM=";
+    hash = "sha256-JY7USkJL/+3yd+EE9atCgldrEFox8EZfDTrpKQ3X19w=";
   };
 
   patches = [
@@ -63,7 +58,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==84.0.0" "setuptools" \
+      --replace-fail "setuptools==84.2.1" "setuptools" \
       --replace-fail "wheel>=0.43,<0.49" "wheel"
   '';
 
