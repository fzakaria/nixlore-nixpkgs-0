From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] yubihsm-connector: 3.0.5 -> 3.0.7
Date: Thu, 12 Mar 2026 10:47:07 +0000
Message-ID: <499213.patch.0250c1f1c07f@nixpkgs.nixlore.dev>
In-Reply-To: <499213@nixpkgs.nixlore.dev>
References: <499213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499213/commits/0250c1f1c07f057515231863edc71b6c5aac5a2c
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aaa4a6cd5a5ad5ca2d0150396554f95ac4b07957)
---
 pkgs/by-name/yu/yubihsm-connector/package.nix | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/yu/yubihsm-connector/package.nix b/pkgs/by-name/yu/yubihsm-connector/package.nix
index ff3db80fb3ae..e70c42a4ba5c 100644
--- a/pkgs/by-name/yu/yubihsm-connector/package.nix
+++ b/pkgs/by-name/yu/yubihsm-connector/package.nix
@@ -4,20 +4,26 @@
   buildGoModule,
   fetchFromGitHub,
   pkg-config,
+  versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "yubihsm-connector";
-  version = "3.0.5";
+  version = "3.0.7";
 
   src = fetchFromGitHub {
     owner = "Yubico";
     repo = "yubihsm-connector";
-    rev = version;
-    hash = "sha256-hiCh/TG1epSmJtaptfVzcPklDTaBh0biKqfM01YoWo0=";
+    rev = finalAttrs.version;
+    hash = "sha256-ddf8IamX8wC8IG9puFDoSKsVqc9KE/LtsJ0Wk0FFquw=";
   };
 
-  vendorHash = "sha256-XW7rEHY3S+M3b6QjmINgrCak+BqCEV3PJP90jz7J47A=";
+  # Don't run go generate in the module fetching
+  overrideModAttrs = _: {
+    preBuild = null;
+  };
+
+  vendorHash = "sha256-vtIXFOptDbBKjnDUSD9ng5tnfYQ3lklwgcEUvKMdCOM=";
 
   nativeBuildInputs = [
     pkg-config
@@ -36,6 +42,10 @@ buildGoModule rec {
     GOOS= GOARCH= go generate
   '';
 
+  doInstallCheck = true;
+  installCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
   meta = {
     description = "Performs the communication between the YubiHSM 2 and applications that use it";
     homepage = "https://developers.yubico.com/yubihsm-connector/";
@@ -43,4 +53,4 @@ buildGoModule rec {
     license = lib.licenses.asl20;
     mainProgram = "yubihsm-connector";
   };
-}
+})
