From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] influxdb2-cli: 2.8.0 -> 2.9.1
Date: Sun, 08 Nov 2026 08:48:58 +0000
Message-ID: <584864.patch.d608a9ab9ab9@nixpkgs.nixlore.dev>
In-Reply-To: <584864@nixpkgs.nixlore.dev>
References: <584864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584864/commits/d608a9ab9ab907e643f3ec4ea15c7831911999e2
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/in/influxdb2-cli/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/influxdb2-cli/package.nix b/pkgs/by-name/in/influxdb2-cli/package.nix
index 4cd697ab2f86..41c747f4bbd4 100644
--- a/pkgs/by-name/in/influxdb2-cli/package.nix
+++ b/pkgs/by-name/in/influxdb2-cli/package.nix
@@ -4,16 +4,17 @@
   installShellFiles,
   lib,
   stdenv,
+  versionCheckHook,
 }:
 
 let
-  version = "2.8.0";
+  version = "2.9.1";
 
   src = fetchFromGitHub {
     owner = "influxdata";
     repo = "influx-cli";
-    rev = "v${version}";
-    sha256 = "sha256-3DCvWaiGLw9OSs/b9za1jgrPDo2Txw5b5h46ElTMEks=";
+    tag = "v${version}";
+    sha256 = "sha256-4bXA7d3DXiUQNBNEYMK+6RzlsKwAjl9ju6qHTL4qP8E=";
   };
 
 in
@@ -24,7 +25,7 @@ buildGoModule {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  vendorHash = "sha256-NsOkQwMH/AANUBReXmGR0fFQAtosA9iSla5JXyhrPYE=";
+  vendorHash = "sha256-SH9QYuk5i3n3E2HaukJ6X75vQYQHZag+DeB4aIYHTPI=";
   subPackages = [ "cmd/influx" ];
 
   ldflags = [
@@ -38,6 +39,10 @@ buildGoModule {
       --zsh  <($out/bin/influx completion zsh)
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
   meta = {
     description = "CLI for managing resources in InfluxDB v2";
     license = lib.licenses.mit;
