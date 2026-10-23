From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] home-assistant-custom-components.solis_modbus: 4.3.0 -> 4.4.0
Date: Fri, 23 Oct 2026 20:24:34 +0000
Message-ID: <578029.patch.6682470d539c@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/6682470d539c6d354ae1b2cab2cd4cfe4ab37eaa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Pho3niX90/solis_modbus/compare/v4.3.0...v4.4.0

Changelog: https://github.com/Pho3niX90/solis_modbus/releases/tag/v4.4.0
---
 .../custom-components/solis_modbus/package.nix           | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/solis_modbus/package.nix b/pkgs/servers/home-assistant/custom-components/solis_modbus/package.nix
index a8f567747d9d..5373e5b8c2a4 100644
--- a/pkgs/servers/home-assistant/custom-components/solis_modbus/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/solis_modbus/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
+  modbus-connection,
   pymodbus,
   pytestCheckHook,
   pytest-homeassistant-custom-component,
@@ -10,18 +11,20 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "Pho3niX90";
   domain = "solis_modbus";
-  version = "4.3.0";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "Pho3niX90";
     repo = "solis_modbus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mJ9v0QwP8SOfZwQW6eXoyOQfg3+Bq9B+th5FE0+Kfco=";
+    hash = "sha256-BsmImf4OWRLnOKB4w0LU3bgayKiRSO3rLR/CAXs5Fq0=";
   };
 
   dependencies = [
+    modbus-connection
     pymodbus
-  ];
+  ]
+  ++ modbus-connection.optional-dependencies.tmodbus;
 
   nativeCheckInputs = [
     pytest-homeassistant-custom-component
