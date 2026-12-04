From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pikpaktui: 0.0.56 -> 0.0.69
Date: Fri, 04 Dec 2026 16:34:20 +0000
Message-ID: <597559.patch.2362aaada483@nixpkgs.nixlore.dev>
In-Reply-To: <597559@nixpkgs.nixlore.dev>
References: <597559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597559/commits/2362aaada483903b24f69fd557962f924db1c77e
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pikpaktui/package.nix | 35 +++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pi/pikpaktui/package.nix b/pkgs/by-name/pi/pikpaktui/package.nix
index ce5d9803a563..2c6b0fdf2b7b 100644
--- a/pkgs/by-name/pi/pikpaktui/package.nix
+++ b/pkgs/by-name/pi/pikpaktui/package.nix
@@ -1,36 +1,61 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
+  installShellFiles,
   pkg-config,
   openssl,
+  sqlite,
+  bashInteractive,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pikpaktui";
-  version = "0.0.56";
+  version = "0.0.69";
 
+  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Bengerthelorf";
     repo = "pikpaktui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LUOVfjNutjtXk4omjSoJNA+b2sACnXZsRNlUB7oWD60=";
+    hash = "sha256-sik2x/DkvQ2TKK4q7o4Md52G940Q5xbzxzEnFCbHMC4=";
   };
 
-  cargoHash = "sha256-lTLZm+gPH4qYfZSsZ4YXcz5Zd8U7JYX+b9U2wwm08ew=";
+  cargoHash = "sha256-uAdszC084Q9wHwScnkQ057Ieeni13/n94inAYE+zWnY=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
 
   env.OPENSSL_NO_VENDOR = 1;
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    sqlite
+  ];
+
+  postPatch = ''
+    substituteInPlace src/cmd/completions.rs \
+      --replace-fail "/bin/bash" "${lib.getExe bashInteractive}"
+  '';
+
+  nativeCheckInputs = [ bashInteractive ];
 
   __darwinAllowLocalNetworking = true;
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd pikpaktui \
+      --bash <($out/bin/pikpaktui completions bash) \
+      --zsh <($out/bin/pikpaktui completions zsh) \
+      --fish <($out/bin/pikpaktui completions fish)
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
