From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] tome4: add update script
Date: Thu, 23 Oct 2025 14:39:35 +0000
Message-ID: <454928.patch.0ba4d0e96e23@nixpkgs.nixlore.dev>
In-Reply-To: <454928@nixpkgs.nixlore.dev>
References: <454928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454928/commits/0ba4d0e96e2358ea1db4737ff8591cba314a574e
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tome4/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/to/tome4/package.nix b/pkgs/by-name/to/tome4/package.nix
index 0d7b218b44ce..d74852014c8e 100644
--- a/pkgs/by-name/to/tome4/package.nix
+++ b/pkgs/by-name/to/tome4/package.nix
@@ -15,6 +15,7 @@
   SDL2_image,
   SDL2_ttf,
   xorg,
+  nix-update-script,
 }:
 
 let
@@ -125,6 +126,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "tome-(.*)"
+    ];
+  };
+
   meta = {
     description = "Tales of Maj'eyal (rogue-like game)";
     mainProgram = "tome4";
