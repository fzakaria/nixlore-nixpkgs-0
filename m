From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] homebridge-config-ui-x: add versionCheckHook
Date: Thu, 30 Oct 2025 14:45:01 +0000
Message-ID: <457005.patch.6c81f75b75f0@nixpkgs.nixlore.dev>
In-Reply-To: <457005@nixpkgs.nixlore.dev>
References: <457005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457005/commits/6c81f75b75f06a3bc1f8ce50fd3c738ddaed94b7
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prepare to fix meta.mainProgram.
Currently, meta.mainProgram points to a non-existent path.
This hook has checked mainProgram since befb2beebd2382aa9a6274b0fd609fbd872d8cc8.
Adding it will help automatically verify the executable name's correctness.
---
 pkgs/by-name/ho/homebridge-config-ui-x/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
index a00f0829a058..7f5ec18f49ea 100644
--- a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
+++ b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
@@ -7,6 +7,7 @@
   npmHooks,
   python3,
   cacert,
+  versionCheckHook,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -53,6 +54,12 @@ buildNpmPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ cacert ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
   meta = {
     description = "Configure Homebridge, monitor and backup from a browser";
     homepage = "https://github.com/homebridge/homebridge-config-ui-x";
