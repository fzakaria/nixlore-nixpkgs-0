From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nextcloud-talk-desktop: fix missing libEGL.so.1
Date: Sat, 06 Dec 2025 19:07:16 +0000
Message-ID: <468499.patch.f445e6b07be0@nixpkgs.nixlore.dev>
In-Reply-To: <468499@nixpkgs.nixlore.dev>
References: <468499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468499/commits/f445e6b07be021b286fdba7fca2a7923b2443a37
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ee47c1586442cc340cc1d5965759f6bf88940b8)
---
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index 327d698d5368..ae163564915b 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -20,6 +20,7 @@
   libGL,
   libglvnd,
   systemd,
+  patchelf,
   nix-update-script,
   undmg,
   makeWrapper,
@@ -125,6 +126,11 @@ let
       runHook postInstall
     '';
 
+    postFixup = ''
+      patchelf --add-needed libGL.so.1 --add-needed libEGL.so.1 \
+        "$out/opt/Nextcloud Talk-linux-x64/Nextcloud Talk"
+    '';
+
     passthru.updateScript = nix-update-script { };
 
     meta = meta // {
