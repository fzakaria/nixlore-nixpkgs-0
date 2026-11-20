From: "satstack" <git@satstack.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] albyhub: 1.23.0 -> 1.24.8
Date: Fri, 20 Nov 2026 16:47:19 +0000
Message-ID: <590910.patch.1e737134bba4@nixpkgs.nixlore.dev>
In-Reply-To: <590910@nixpkgs.nixlore.dev>
References: <590910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590910/commits/1e737134bba4c0e721b18979032322609cc6d63d
X-GitHub-Login: satstack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/al/albyhub/bark-ffi-go/default.nix | 11 +++++++----
 pkgs/by-name/al/albyhub/ldk-node-go/default.nix |  6 +++---
 pkgs/by-name/al/albyhub/ldk-node/default.nix    |  8 ++++----
 pkgs/by-name/al/albyhub/package.nix             |  8 ++++----
 4 files changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/al/albyhub/bark-ffi-go/default.nix b/pkgs/by-name/al/albyhub/bark-ffi-go/default.nix
index f3fea0ce372a..fa6d49350ba1 100644
--- a/pkgs/by-name/al/albyhub/bark-ffi-go/default.nix
+++ b/pkgs/by-name/al/albyhub/bark-ffi-go/default.nix
@@ -3,27 +3,30 @@
   rustPlatform,
   fetchFromGitLab,
   protobuf,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bark-ffi-go";
-  version = "0.2.3";
+  version = "0.8.1";
 
   src = fetchFromGitLab {
     owner = "ark-bitcoin";
     repo = "bark-ffi-bindings";
-    rev = "3c626a43d7523c4d19e867bd453ec80c541780c7";
-    hash = "sha256-PbGTbVMO2L+gQpZQewkR0uo6fxqrVUjT/eAsnz2o/u4=";
+    rev = "66d047f7ee08c2bca3675605ea7a88bc8b50adb3";
+    hash = "sha256-Dq4DfRYb5kVmdBJ6J909Z8zXOTzv6JhUBJ3yE/jXN24=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/golang/rust";
 
-  cargoHash = "sha256-OED+NqNt71771UDZ1M8Ks/Yfx8YNjfL246FKMeLFfLg=";
+  cargoHash = "sha256-K4/9rp9ktZU67TzaHYO655CgzasUG+iH3vfiK7ccVto=";
 
   cargoBuildFlags = [ "--lib" ];
 
   doCheck = false;
 
+  buildInputs = [ sqlite ];
+
   nativeBuildInputs = [
     protobuf
   ];
diff --git a/pkgs/by-name/al/albyhub/ldk-node-go/default.nix b/pkgs/by-name/al/albyhub/ldk-node-go/default.nix
index d50b31b72d54..f26fd6200fb3 100644
--- a/pkgs/by-name/al/albyhub/ldk-node-go/default.nix
+++ b/pkgs/by-name/al/albyhub/ldk-node-go/default.nix
@@ -7,13 +7,13 @@
 
 buildGoModule {
   pname = "ldk-node-go";
-  version = "0-unstable-2026-06-08";
+  version = "0-unstable-2026-11-18";
 
   src = fetchFromGitHub {
     owner = "getAlby";
     repo = "ldk-node-go";
-    rev = "5ba22268f000c78baa5cf57329eb0b1c07bd91d7";
-    hash = "sha256-+fuCvc2SuxBLXiacfc+0oNzAsBgFjUJgZ0+5B4Sy4vs=";
+    rev = "d98e7ace35be33f2d1a3350a00c7c5666f5bfa89";
+    hash = "sha256-Y1denvXvcw/DIyHZ2SguI3qUVOqCFtrmBj4tJ54I6tY=";
   };
 
   vendorHash = null;
diff --git a/pkgs/by-name/al/albyhub/ldk-node/default.nix b/pkgs/by-name/al/albyhub/ldk-node/default.nix
index b197dc46a767..a889f572cddc 100644
--- a/pkgs/by-name/al/albyhub/ldk-node/default.nix
+++ b/pkgs/by-name/al/albyhub/ldk-node/default.nix
@@ -9,18 +9,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ldk-node";
-  version = "0-unstable-2026-06-08";
+  version = "0-unstable-2026-11-18";
 
   src = fetchFromGitHub {
     owner = "getAlby";
     repo = "ldk-node";
-    rev = "549107b4d731bc9af06b81fbcd65463e3055df16";
-    hash = "sha256-7S/+po+a6DkUCnfCrwBMfMnsHzbLcvSiPxEmQc2Hzr0=";
+    rev = "561ba34f72fcedd2bc063752a1328a5bbebc004b";
+    hash = "sha256-D9RITOsbXJYjUBpERbzdpUEbRfQFop0zr1SgxDbsjIY=";
   };
 
   buildFeatures = [ "uniffi" ];
 
-  cargoHash = "sha256-30eLUzxBiGwQqWOD8MR9eOG8LWM5T8eTQuMTK3bjmV8=";
+  cargoHash = "sha256-EaBwhEicEI1rqQGT3PmRLM8yj3/nAInx2SYv9ovETKc=";
 
   # Skip tests because they download bitcoin-core and electrs zip files, and then fail
   doCheck = false;
diff --git a/pkgs/by-name/al/albyhub/package.nix b/pkgs/by-name/al/albyhub/package.nix
index b7b200b5e9f5..724d4f7cb5e2 100644
--- a/pkgs/by-name/al/albyhub/package.nix
+++ b/pkgs/by-name/al/albyhub/package.nix
@@ -23,16 +23,16 @@ in
 
 buildGoModule (finalAttrs: {
   pname = "albyhub";
-  version = "1.23.0";
+  version = "1.24.8";
 
   src = fetchFromGitHub {
     owner = "getAlby";
     repo = "hub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1mdpsctrQN012+HAWSgorzlN2UBA5D4+sZIIVYCq8k8=";
+    hash = "sha256-3UzM1sf5jn6NwiplkwEoU5nvOfv52McBc9if0m6RsUg=";
   };
 
-  vendorHash = "sha256-xQkQIWBrbrXzU9/5BMD3/+KKR847gh4XQrwj/CDoml0=";
+  vendorHash = "sha256-SkTOUbMGHr+OYypGtS5kKP7u53FMZzA0rd0LbfpcVJY=";
   proxyVendor = true; # needed for secp256k1-zkp CGO bindings
 
   postPatch = ''
@@ -57,7 +57,7 @@ buildGoModule (finalAttrs: {
 
   frontendYarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/frontend/yarn.lock";
-    hash = "sha256-VI4FRe1kzVMqqcZ68nZmZqmXW7FOQMbJ0z8QqZoLYEA=";
+    hash = "sha256-ztTZQ1cYVYzmJYwFn012dw7hgy4Pc6kgNZWLvJUPV/U=";
   };
 
   preBuild = ''
