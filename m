From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.opentelemetry-semantic-conventions-ai: run the test
Date: Wed, 27 May 2026 15:18:06 +0000
Message-ID: <524890.patch.3df63464830f@nixpkgs.nixlore.dev>
In-Reply-To: <524890@nixpkgs.nixlore.dev>
References: <524890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524890/commits/3df63464830fe406d9bdc3fdb209df94c164c370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is only 1.
---
 .../opentelemetry-semantic-conventions-ai/default.nix        | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix b/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix
index 14c16f870d03..b282e160d6ea 100644
--- a/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix
@@ -5,6 +5,7 @@
   hatchling,
   opentelemetry-sdk,
   opentelemetry-semantic-conventions,
+  pytestCheckHook,
 }:
 let
   version = "0.4.15";
@@ -27,6 +28,10 @@ buildPythonPackage {
     opentelemetry-semantic-conventions
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [ "opentelemetry.semconv_ai" ];
 
   meta = {
