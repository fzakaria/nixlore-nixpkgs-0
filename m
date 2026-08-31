From: "Kaare Hoff Skovgaard" <khs@orbit.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gram: Add extension_cli output
Date: Mon, 31 Aug 2026 09:40:21 +0000
Message-ID: <558314.patch.3168c29fe834@nixpkgs.nixlore.dev>
In-Reply-To: <558314@nixpkgs.nixlore.dev>
References: <558314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558314/commits/3168c29fe834c595b8a41ccdeb7e4270b5a7305f
X-GitHub-Login: kastermester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This output is needed if compiling extensions for gram.
Adding this output should unlock creating packages for the
extensions themselves later on, but for now it allows
external experimentation for doing this outside of nixpkgs.
---
 pkgs/by-name/gr/gram/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/gram/package.nix b/pkgs/by-name/gr/gram/package.nix
index 274b3167e54f..e9923052fe87 100644
--- a/pkgs/by-name/gr/gram/package.nix
+++ b/pkgs/by-name/gr/gram/package.nix
@@ -26,6 +26,7 @@
   writableTmpDirAsHomeHook,
 
   buildRemoteServer ? true,
+  buildExtensionCli ? true,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -37,6 +38,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals buildRemoteServer [
     "remote_server"
+  ]
+  ++ lib.optionals buildExtensionCli [
+    "extension_cli"
   ];
 
   src = fetchFromCodeberg {
@@ -89,7 +93,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package=gram"
     "--package=cli"
   ]
-  ++ lib.optionals buildRemoteServer [ "--package=remote_server" ];
+  ++ lib.optionals buildRemoteServer [ "--package=remote_server" ]
+  ++ lib.optionals buildExtensionCli [ "--package=extension_cli" ];
 
   env = {
     ALLOW_MISSING_LICENSES = true;
@@ -158,6 +163,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   + lib.optionalString buildRemoteServer ''
     install -Dm755 $release_target/remote_server $remote_server/bin/${finalAttrs.remoteServerExecutableName}
   ''
+  + lib.optionalString buildExtensionCli ''
+    install -Dm755 $release_target/gram-extension $extension_cli/bin/gram-extension
+  ''
   + ''
     runHook postInstall
   '';
