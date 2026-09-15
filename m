From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motrix-next: 3.9.8 -> 3.9.9
Date: Tue, 15 Sep 2026 15:47:45 +0000
Message-ID: <562060.rc4017531466@nixpkgs.nixlore.dev>
In-Reply-To: <562060.rc4011403502@nixpkgs.nixlore.dev>
References: <562060@nixpkgs.nixlore.dev> <562060.rc4011403502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562060#discussion_r4017531466
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/motrix-next/package.nix b/pkgs/by-name/mo/motrix-next/package.nix
> @@ -75,8 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    cargoRoot = "src-tauri";
>    buildAndTestSubdir = finalAttrs.cargoRoot;
>  
> -  # Some tests on macOS attempt to retrieve system settings, such as the default browser and system proxy.

passes for me
```
diff --git a/pkgs/by-name/mo/motrix-next/package.nix b/pkgs/by-name/mo/motrix-next/package.nix
index 162e8cf4776c..f5c874a0b472 100644
--- a/pkgs/by-name/mo/motrix-next/package.nix
+++ b/pkgs/by-name/mo/motrix-next/package.nix
@@ -19,6 +19,7 @@
   desktop-file-utils,
   xdg-utils,
   nix-update-script,
+  coreutils,
 }:
 let
   pnpm = pnpm_11;
@@ -75,7 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  doCheck = false;
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   tauriBuildFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "--no-sign" ];
 
@@ -86,6 +87,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       .plugins.updater = {"active": false, "pubkey": "", "endpoints": []}
     ' \
     src-tauri/tauri.conf.json | sponge src-tauri/tauri.conf.json
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace src-tauri/src/commands/protocol/linux.rs \
+      --replace-fail /usr/bin/true ${lib.getExe' coreutils "true"} \
+      --replace-fail /usr/bin/false ${stdenv.shell}
   '';
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''

```
