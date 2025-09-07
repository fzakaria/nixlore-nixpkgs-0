From: "Ephemeral" <theephemeral.txt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar-lyric: 0.11.0 -> 0.12.0
Date: Sun, 07 Sep 2025 07:55:38 +0000
Message-ID: <440841.patch.6fc18010384c@nixpkgs.nixlore.dev>
In-Reply-To: <440841@nixpkgs.nixlore.dev>
References: <440841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440841/commits/6fc18010384c7e7204282f15354533377ba446ac
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Nadim147c/waybar-lyric/releases/tag/v0.12.0
---
 pkgs/by-name/wa/waybar-lyric/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waybar-lyric/package.nix b/pkgs/by-name/wa/waybar-lyric/package.nix
index ee5956c32df1..6debdc1e504c 100644
--- a/pkgs/by-name/wa/waybar-lyric/package.nix
+++ b/pkgs/by-name/wa/waybar-lyric/package.nix
@@ -1,22 +1,24 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  installShellFiles,
 }:
 buildGoModule (finalAttrs: {
   pname = "waybar-lyric";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "Nadim147c";
     repo = "waybar-lyric";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1n00yxeDlxn/BzDF4cc+JkJZMmEtZftqey3Hwg6aAKI=";
+    hash = "sha256-UHz4eKHfwrvNMil5DYoSBFqIvhENYd075w86xRoYNCU=";
   };
 
-  vendorHash = "sha256-DBtSC+ePl6dvHqB10FyeojnYoT3mmsWAnbs/lZLibl8=";
+  vendorHash = "sha256-49bK9SDNSsTYT4Mmkzn6kLs7CRozxCKEN/jr6QH0JmY=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -27,6 +29,14 @@ buildGoModule (finalAttrs: {
     export XDG_CACHE_HOME=$(mktemp -d)
   '';
 
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd waybar-lyric \
+            --bash <($out/bin/waybar-lyric _carapace bash) \
+            --fish <($out/bin/waybar-lyric _carapace fish) \
+            --zsh <($out/bin/waybar-lyric _carapace zsh)
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
