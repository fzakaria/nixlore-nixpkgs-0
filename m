From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumi: 3.268.0 -> 3.273.0
Date: Thu, 22 Oct 2026 15:09:08 +0000
Message-ID: <577415.patch.34413fa60ffd@nixpkgs.nixlore.dev>
In-Reply-To: <577415@nixpkgs.nixlore.dev>
References: <577415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577415/commits/34413fa60ffd8266ef7dab7107e66ca2161fe15a
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/package.nix                       | 9 ++++++---
 pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix    | 2 +-
 pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix     | 2 +-
 pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix | 2 +-
 pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix | 2 +-
 5 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
index 1e7dfd7fa8a3..636488e7c985 100644
--- a/pkgs/by-name/pu/pulumi/package.nix
+++ b/pkgs/by-name/pu/pulumi/package.nix
@@ -17,18 +17,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pulumi";
-  version = "3.268.0";
+  version = "3.273.0";
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "pulumi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b3dWvPxaOfpreVEHZ3SxgWo5XEZGr/NrPZRwFL443zQ=";
+    hash = "sha256-3oTzIgMcrHujogWPbo2lJfw9n/BEc/nxUyAu+WMXEUA=";
     # Some tests rely on checkout directory name
     name = "pulumi";
   };
 
-  vendorHash = "sha256-BkSrtTfrpTuC05aTsgH+wOwdLYudYT7/NvPgQMOInVU=";
+  vendorHash = "sha256-2gshVmFPjQ+IAXQb8EC02CD8NyfF/UhpIy8wrANx9Aw=";
 
   sourceRoot = "${finalAttrs.src.name}/pkg";
 
@@ -171,6 +171,9 @@ buildGoModule (finalAttrs: {
 
         # Requires unavailable access token.
         "TestRunNewYesWithAILanguage"
+
+        # Requires a logged-in backend (fails with "PULUMI_ACCESS_TOKEN must be set").
+        "TestWatchRemovalError"
       ]
     }$"
   ];
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix
index f25f2a29e917..e5cbda88353c 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix
@@ -12,7 +12,7 @@ let
 
     sourceRoot = "${finalAttrs.src.name}/sdk/nodejs/cmd/pulumi-language-bun";
 
-    vendorHash = null;
+    vendorHash = "sha256-Fps7U7ORVPaOloJCAiz9sxqinZIxQmYxPv7eQoiR4hk=";
 
     ldflags = [
       "-s"
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
index ff2baf8ea62b..84238b260dad 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/go/pulumi-language-go";
 
-  vendorHash = "sha256-3W8ophvB7o0yH9wVjDMOfkvCEloMYFu7bBld3vO02FE=";
+  vendorHash = "sha256-S6KoEI12n8n4sYOHYgtCPhNXd7lTkem5+t7rVoPnjWA=";
 
   ldflags = [
     "-s"
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
index 6e876aa6c53a..9cf25c9c736c 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/nodejs/cmd/pulumi-language-nodejs";
 
-  vendorHash = "sha256-GYgs77mevouemfGfjqZ6buejEZMNybSLRWhwlAa17aE=";
+  vendorHash = "sha256-TN3CvIkUivZEBYQOxoUnU5KV/WFikmWRox5T4+3/xww=";
 
   ldflags = [
     "-s"
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
index c2dd7936c680..eb4f07f80792 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/python/cmd/pulumi-language-python";
 
-  vendorHash = "sha256-BOUv5EtgAA6/56GVQr8Em8HQ61hAgk3qvI1Dp4bH+KM=";
+  vendorHash = "sha256-n4ee9Gs4Mg74wAq6/y5/Z93NtEwzkJuLZ4S0x8Ldqns=";
 
   ldflags = [
     "-s"
