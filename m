From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nethack-3d: fix update script
Date: Fri, 27 Nov 2026 18:27:34 +0000
Message-ID: <594297.patch.00ddfe721123@nixpkgs.nixlore.dev>
In-Reply-To: <594297@nixpkgs.nixlore.dev>
References: <594297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594297/commits/00ddfe72112353bb7a36d435a98cd693820b06be
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has a release tagged quest-runtime-20260923-2, which the update
script was trying to update to. This fixes it by using the same
version-regex as borgbackup to restrict it to only x.y.z releases.

See https://nixpkgs-update-logs.nixos.org/nethack-3d/2026-11-19.log.
---
 pkgs/by-name/ne/nethack-3d/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nethack-3d/package.nix b/pkgs/by-name/ne/nethack-3d/package.nix
index 97b375be2227..a537eedfa1ca 100644
--- a/pkgs/by-name/ne/nethack-3d/package.nix
+++ b/pkgs/by-name/ne/nethack-3d/package.nix
@@ -59,7 +59,12 @@ buildNpmPackage (finalAttrs: {
   '';
 
   passthru.updateScript = nix-update-script {
-    extraArgs = [ "--generate-lockfile" ];
+    extraArgs = [
+      "--generate-lockfile"
+      # Only match tags formatted as x.y.z (e.g., 1.2.3)
+      "--version-regex"
+      "^([0-9]+\\.[0-9]+\\.[0-9]+)$"
+    ];
   };
 
   meta = {
