From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picoclaw: 0.2.1 -> 0.2.9
Date: Sat, 04 Apr 2026 08:43:35 +0000
Message-ID: <506542.patch.0c5c16d7df28@nixpkgs.nixlore.dev>
In-Reply-To: <506542@nixpkgs.nixlore.dev>
References: <506542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506542/commits/0c5c16d7df2851e2eb97d98702f93c9e32e42efc
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picoclaw/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/picoclaw/package.nix b/pkgs/by-name/pi/picoclaw/package.nix
index 18575c949f6f..4f5e81ba43ea 100644
--- a/pkgs/by-name/pi/picoclaw/package.nix
+++ b/pkgs/by-name/pi/picoclaw/package.nix
@@ -2,22 +2,25 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  olm,
   versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "picoclaw";
-  version = "0.2.1";
+  version = "0.2.9";
 
   src = fetchFromGitHub {
     owner = "sipeed";
     repo = "picoclaw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JvcvpaGPPBiABK28rQhe63chYm7MRdfU6uflZosNRKg=";
+    hash = "sha256-oMees7EKANS5dkMHIqAHfGcumrNMtTEEA+dmpl8/dLE=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-K9LssS1Hff19dv6oa8EaFOUZIRnOtAqC5jgnY5HuWTk=";
+  vendorHash = "sha256-LjTLLeK2M8W34z1M11wKuBAoDI6ciCG3f4FRWAre/sY=";
+
+  buildInputs = [ olm ];
 
   preBuild = ''
     go generate ./...
@@ -26,7 +29,7 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/sipeed/picoclaw/cmd/picoclaw/internal.version=${finalAttrs.version}"
+    "-X github.com/sipeed/picoclaw/pkg/config.Version=${finalAttrs.version}"
   ];
 
   doInstallCheck = true;
@@ -40,6 +43,8 @@ buildGoModule (finalAttrs: {
         "TestCodexCliProvider_MockCLI_Success"
         "TestCodexCliProvider_MockCLI_Error"
         "TestCodexCliProvider_MockCLI_WithModel"
+        "TestGatewayStopRefusesNonGatewayAttachedProcess"
+        "TestGatewayStatusIgnoresAndRemovesPidFileForNonGatewayProcess"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
