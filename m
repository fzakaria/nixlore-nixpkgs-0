From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] px0: 0.1.4 -> 0.1.21
Date: Wed, 25 Nov 2026 18:06:22 +0000
Message-ID: <593201.patch.be0479a2ea45@nixpkgs.nixlore.dev>
In-Reply-To: <593201@nixpkgs.nixlore.dev>
References: <593201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593201/commits/be0479a2ea45b6ac690462bd6f50f25147ebe365
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now generates web/app.js with scripts/build-web.js before the Go build, so run it in preBuild. The tests need git and, on Darwin, local networking. Skip TestStaticAssetServing, because the source tag does not contain the bundled Mermaid script.

Changelog: https://github.com/px0-ai/px0/releases/tag/v0.1.21
---
 pkgs/by-name/px/px0/package.nix | 37 ++++++++++++++++++++++++++-------
 1 file changed, 30 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/px/px0/package.nix b/pkgs/by-name/px/px0/package.nix
index a8f45435b93b..78b579346c42 100644
--- a/pkgs/by-name/px/px0/package.nix
+++ b/pkgs/by-name/px/px0/package.nix
@@ -3,29 +3,52 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
+  git,
+  nodejs,
   versionCheckHook,
   nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "px0";
-  version = "0.1.4";
+  version = "0.1.21";
 
   src = fetchFromGitHub {
     owner = "px0-ai";
     repo = "px0";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1r000izgL1EFsBpIkyb8u6+RVhV58qHf+AshSYtINmY=";
+    hash = "sha256-rOWJV6kEMHjnC0mEOGUeoB0HPOWk1Tv9OMRnRNk2Qvk=";
   };
 
   __structuredAttrs = true;
 
-  vendorHash = "sha256-71+6I0u3en/Aw3PVMXx6dF+NQtCiE1T+kd7MENCKnlk=";
+  __darwinAllowLocalNetworking = true;
 
-  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "-skip"
-    "TestListenPortFallback|TestTelemetrySessionLifecycle"
-  ];
+  vendorHash = "sha256-GJAd0mo4s7ybFizzXvfT79CyDR/qC6BkbUtS/2y1XEI=";
+
+  nativeBuildInputs = [ nodejs ];
+
+  nativeCheckInputs = [ git ];
+
+  preBuild = ''
+    node scripts/build-web.js
+  '';
+
+  checkFlags =
+    let
+      skippedTests = [
+        # The source tag does not contain the bundled Mermaid script.
+        "TestStaticAssetServing"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        "TestListenPortFallback"
+        "TestTelemetrySessionLifecycle"
+      ];
+    in
+    [
+      "-skip"
+      "^(${lib.concatStringsSep "|" skippedTests})$"
+    ];
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
