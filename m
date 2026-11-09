From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ashell: fix update script
Date: Mon, 09 Nov 2026 22:14:06 +0000
Message-ID: <585734.patch.6c9279183806@nixpkgs.nixlore.dev>
In-Reply-To: <585734@nixpkgs.nixlore.dev>
References: <585734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585734/commits/6c927918380659f11ee50517d86534ce754922cf
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ashell/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
index 54c085af8eb7..1b07d8548bcf 100644
--- a/pkgs/by-name/as/ashell/package.nix
+++ b/pkgs/by-name/as/ashell/package.nix
@@ -48,7 +48,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ finalAttrs.runtimeDependencies;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--use-github-releases" ];
+  };
 
   meta = {
     description = "Ready to go Wayland status bar for Hyprland";
