From: "Ephemeral" <theephemeral.txt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] waybar-lyric: 0.12.2 -> 0.14.3
Date: Sun, 21 Dec 2025 10:41:09 +0000
Message-ID: <472931.patch.897d6d6f5ba4@nixpkgs.nixlore.dev>
In-Reply-To: <472931@nixpkgs.nixlore.dev>
References: <472931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472931/commits/897d6d6f5ba4ecc63b8679a0fadd403d6fc93aa7
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog for 0.14.3 can be found at
https://github.com/Nadim147c/waybar-lyric/releases/tag/v0.14.3

I've add version injection via ldflags and shell completions via
installShellCompletion (installShellFiles).
---
 pkgs/by-name/wa/waybar-lyric/package.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waybar-lyric/package.nix b/pkgs/by-name/wa/waybar-lyric/package.nix
index 5e21e5722495..20f6b9501a40 100644
--- a/pkgs/by-name/wa/waybar-lyric/package.nix
+++ b/pkgs/by-name/wa/waybar-lyric/package.nix
@@ -1,22 +1,38 @@
 {
+  stdenv,
   lib,
   buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  installShellFiles,
 }:
 buildGoModule (finalAttrs: {
   pname = "waybar-lyric";
-  version = "0.12.2";
+  version = "0.14.3";
 
   src = fetchFromGitHub {
     owner = "Nadim147c";
     repo = "waybar-lyric";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2iuMlcKDnhRc3PZNMjhkHElEyVdx8+p+ONHn8lC4dQ0=";
+    hash = "sha256-bpc0AF/PcdmkVr791uT2PxgV59wTAAtFMFtKHKwtkQI=";
   };
 
-  vendorHash = "sha256-JpAlpTHPxPWHBCeegnUVYsM9LjUCuvfFd0JjQpCccaM=";
+  vendorHash = "sha256-TeAZDSiww9/v3uQl8THJZdN/Ffp+FsZ3TsRStE3ndKA=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd waybar-lyric \
+      --bash <($out/bin/waybar-lyric _carapace bash) \
+      --fish <($out/bin/waybar-lyric _carapace fish) \
+      --zsh <($out/bin/waybar-lyric _carapace zsh)
+  '';
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
