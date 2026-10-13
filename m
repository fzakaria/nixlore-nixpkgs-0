From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woodpecker-{agent,cli,server}: 3.18.0 -> 3.19.0
Date: Tue, 13 Oct 2026 14:26:33 +0000
Message-ID: <573609.patch.0cfd294e392a@nixpkgs.nixlore.dev>
In-Reply-To: <573609@nixpkgs.nixlore.dev>
References: <573609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573609/commits/0cfd294e392a0f45d42d1bbbcc61dffaf9159c42
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 209ad61aa36361999cd4eb947c3448ae35729b55)
---
 .../tools/continuous-integration/woodpecker/agent.nix     | 4 ++--
 .../tools/continuous-integration/woodpecker/cli.nix       | 4 ++--
 .../tools/continuous-integration/woodpecker/common.nix    | 8 ++++----
 .../tools/continuous-integration/woodpecker/server.nix    | 4 ++--
 .../tools/continuous-integration/woodpecker/webui.nix     | 1 -
 5 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/agent.nix b/pkgs/development/tools/continuous-integration/woodpecker/agent.nix
index 693772f82b98..a24e9386e8e7 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/agent.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/agent.nix
@@ -1,8 +1,8 @@
-{ buildGoModule, callPackage }:
+{ buildGo127Module, callPackage }:
 let
   common = callPackage ./common.nix { };
 in
-buildGoModule {
+buildGo127Module {
   pname = "woodpecker-agent";
   inherit (common)
     version
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/cli.nix b/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
index af9f7c1aba2c..1a6d71805b1e 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
@@ -1,5 +1,5 @@
 {
-  buildGoModule,
+  buildGo127Module,
   callPackage,
   installShellFiles,
   lib,
@@ -8,7 +8,7 @@
 let
   common = callPackage ./common.nix { };
 in
-buildGoModule {
+buildGo127Module {
   pname = "woodpecker-cli";
   inherit (common)
     version
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
index 04c56b14f6c6..8274b0a3d29a 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/common.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
@@ -1,8 +1,8 @@
 { lib, fetchFromGitHub }:
 let
-  version = "3.18.0";
-  vendorHash = "sha256-BLqkVqMadojMeL27L3YbRn2rmgtqixZidrpbhmE63lg=";
-  nodeModulesHash = "sha256-1gz7R1bkW4spv8gFWa6uGyGzmCy7LerVMpd7leLQuLw=";
+  version = "3.19.0";
+  vendorHash = "sha256-Q9ZhHBRmBsmTMbSLyipB3NH3u1QEFEXXWB+oF7wjXG4=";
+  nodeModulesHash = "sha256-dwcyWe+5TUjqpSmQcnXColNO9x/pRTGH2l60wrDcsrU=";
 in
 {
   inherit version vendorHash nodeModulesHash;
@@ -11,7 +11,7 @@ in
     owner = "woodpecker-ci";
     repo = "woodpecker";
     tag = "v${version}";
-    hash = "sha256-4RJ6iSrTbHzucVT/eu/wfe0bAKn7wEp5l6zd9GmGvO4=";
+    hash = "sha256-KSw0hK0NAEB7Q9ycgCQ2B3X41qEn+kkc/o359IGCLyA=";
   };
 
   postInstall = ''
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/server.nix b/pkgs/development/tools/continuous-integration/woodpecker/server.nix
index f1847654cf76..6cdea0d7de64 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/server.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/server.nix
@@ -1,11 +1,11 @@
 {
-  buildGoModule,
+  buildGo127Module,
   callPackage,
 }:
 let
   common = callPackage ./common.nix { };
 in
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "woodpecker-server";
   inherit (common)
     version
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/webui.nix b/pkgs/development/tools/continuous-integration/woodpecker/webui.nix
index 447849735c23..a2e13d290477 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/webui.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/webui.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   stdenv,
   callPackage,
   nodejs,
