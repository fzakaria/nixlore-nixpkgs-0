From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] esphome-device-builder: set passthru.tests
Date: Fri, 07 Aug 2026 17:15:23 +0000
Message-ID: <550245.patch.03820811118c@nixpkgs.nixlore.dev>
In-Reply-To: <550245@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245/commits/03820811118cae5e434e2e3477c702a9d67424f0
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esphome-device-builder/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
index 2921b4a2ab5d..7100c7509421 100644
--- a/pkgs/by-name/es/esphome-device-builder/package.nix
+++ b/pkgs/by-name/es/esphome-device-builder/package.nix
@@ -8,6 +8,7 @@
   versionCheckHook,
   esptool,
   esphome,
+  nixosTests,
 }:
 
 let
@@ -138,6 +139,10 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   ];
 
   passthru = {
+    tests = {
+      inherit (nixosTests) esphome;
+    };
+
     frontend = pythonPackages.esphome-device-builder-frontend;
     updateScript = callPackage ./update.nix { };
   };
