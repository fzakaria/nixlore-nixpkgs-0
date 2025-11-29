From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-talk-desktop: fix missing libEGL.so.1
Date: Sat, 29 Nov 2025 09:38:45 +0000
Message-ID: <466201.patch.5ee47c158644@nixpkgs.nixlore.dev>
In-Reply-To: <466201@nixpkgs.nixlore.dev>
References: <466201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466201/commits/5ee47c1586442cc340cc1d5965759f6bf88940b8
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
