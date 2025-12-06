From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud-talk-desktop: fix missing libEGL.so.1
Date: Sat, 06 Dec 2025 19:16:26 +0000
Message-ID: <468503.patch.92eb8bd2e940@nixpkgs.nixlore.dev>
In-Reply-To: <468503@nixpkgs.nixlore.dev>
References: <468503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468503/commits/92eb8bd2e9404664eb50009e5519cc3c474a945f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ee47c1586442cc340cc1d5965759f6bf88940b8)
---
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index e8858341eff6..4c5efe8d1a8d 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -20,6 +20,7 @@
   libGL,
   libglvnd,
   systemd,
+  patchelf,
   nix-update-script,
 }:
 
@@ -102,6 +103,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postFixup = ''
+    patchelf --add-needed libGL.so.1 --add-needed libEGL.so.1 \
+      "$out/opt/Nextcloud Talk-linux-x64/Nextcloud Talk"
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
