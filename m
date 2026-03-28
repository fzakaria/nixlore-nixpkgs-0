From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] syncyomi: add passthru.updateScript
Date: Sat, 28 Mar 2026 18:54:41 +0000
Message-ID: <504447.patch.2fbaf6ce6f8c@nixpkgs.nixlore.dev>
In-Reply-To: <504447@nixpkgs.nixlore.dev>
References: <504447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504447/commits/2fbaf6ce6f8c1fefa078de05de0746affb4ccb11
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncyomi/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
index 4cca98df7a2b..a9dc8df75a4f 100644
--- a/pkgs/by-name/sy/syncyomi/package.nix
+++ b/pkgs/by-name/sy/syncyomi/package.nix
@@ -8,6 +8,7 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   esbuild,
+  nix-update-script,
 }:
 let
   lockedEsbuild = esbuild.overrideAttrs (
@@ -88,6 +89,8 @@ buildGoModule (finalAttrs: {
     mv $out/bin/SyncYomi $out/bin/syncyomi
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Open-source project to synchronize Tachiyomi manga reading progress and library across multiple devices";
     homepage = "https://github.com/SyncYomi/SyncYomi";
