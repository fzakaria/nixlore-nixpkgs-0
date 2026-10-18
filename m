From: "Kemal Ozturk" <51798197+ozturkkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-control: ignore GitHub pre-releases in updateScript
Date: Sun, 18 Oct 2026 19:21:42 +0000
Message-ID: <575719.patch.ef0dda1b453d@nixpkgs.nixlore.dev>
In-Reply-To: <575719@nixpkgs.nixlore.dev>
References: <575719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575719/commits/ef0dda1b453da90aa974dbbc2bdab3ec75c6366f
X-GitHub-Login: ozturkkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/fr/framework-control/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/framework-control/package.nix b/pkgs/by-name/fr/framework-control/package.nix
index f3c0dc1471fb..72d3240a4c21 100644
--- a/pkgs/by-name/fr/framework-control/package.nix
+++ b/pkgs/by-name/fr/framework-control/package.nix
@@ -76,7 +76,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       $out/share/icons/hicolor/256x256/apps/framework-control.png
   '';
 
-  passthru.updateScript = nix-update-script { };
+  # Upstream pre-releases use plain version tags; the releases API exposes the prerelease flag.
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
 
   meta = {
     description = "Lightweight control surface for Framework laptops";
