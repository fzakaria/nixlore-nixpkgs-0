From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoraxy: 3.3.1 -> 3.3.3
Date: Sat, 01 Aug 2026 15:05:39 +0000
Message-ID: <548107.patch.4bc8f1b2fdca@nixpkgs.nixlore.dev>
In-Reply-To: <548107@nixpkgs.nixlore.dev>
References: <548107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548107/commits/4bc8f1b2fdca71f4788334642dac34e2068fe6ae
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated `checkFlags` - Skip `TestEventDeSerialization` test (Upstream
test bug)
Added `versionCheckHook`
---
 pkgs/by-name/zo/zoraxy/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zo/zoraxy/package.nix b/pkgs/by-name/zo/zoraxy/package.nix
index 01162decc07f..f9f46a8a3a11 100644
--- a/pkgs/by-name/zo/zoraxy/package.nix
+++ b/pkgs/by-name/zo/zoraxy/package.nix
@@ -2,22 +2,23 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "zoraxy";
-  version = "3.3.1";
+  version = "3.3.3";
 
   src = fetchFromGitHub {
     owner = "tobychui";
     repo = "zoraxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NhjT1z/O2KJtlF/LkGWgxhm2/i83mJUZeBHDiZke0FE=";
+    hash = "sha256-TpkDGFmYKKMeU62mcCM0YWtvADdQk7/uP0KkskelnBI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
 
-  vendorHash = "sha256-HaQP6ZARSHwEnW/G95t5NHdM8/EcXEfN2Q1wPVRWIzQ=";
+  vendorHash = "sha256-yQyq4RrRdIzmx6O19/ogt6zid+7HDTIYvZtpMcQKuqY=";
 
   checkFlags =
     let
@@ -34,8 +35,14 @@ buildGoModule (finalAttrs: {
         "TestGetPluginListFromURL"
         "TestUpdateDownloadablePluginList"
       ];
+      # Upstream test bug: AccessRuleCreatedEvent gained a `trust_proxy_headers_only`
+      # field in 3.3.3 but the test's hardcoded expectedJson was not updated.
+      brokenTests = [ "TestEventDeSerialization/AccessRuleCreated" ];
     in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+    [ "-skip=^${builtins.concatStringsSep "$|^" (skippedTests ++ brokenTests)}$" ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
     description = "General purpose HTTP reverse proxy and forwarding tool written in Go";
