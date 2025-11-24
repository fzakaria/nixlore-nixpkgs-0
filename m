From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty: Add versionCheckHook
Date: Mon, 24 Nov 2025 16:22:33 +0000
Message-ID: <464619.patch.b79b3a33d6e6@nixpkgs.nixlore.dev>
In-Reply-To: <464619@nixpkgs.nixlore.dev>
References: <464619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464619/commits/b79b3a33d6e6c2da12d422672f64caa78548bbd6
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
index e84329a308d5..a755e04092ef 100644
--- a/pkgs/by-name/al/alacritty/package.nix
+++ b/pkgs/by-name/al/alacritty/package.nix
@@ -24,6 +24,7 @@
 
   nix-update-script,
   withGraphics ? false,
+  versionCheckHook,
 }:
 let
   rpathLibs = [
@@ -142,6 +143,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = {
     description = "Cross-platform, GPU-accelerated terminal emulator";
     homepage =
