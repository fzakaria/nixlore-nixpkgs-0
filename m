From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system.etc.overlay: handle case where bind mount is a symlink
Date: Wed, 27 Aug 2025 07:18:30 +0000
Message-ID: <437424.patch.b53605b1ac58@nixpkgs.nixlore.dev>
In-Reply-To: <437424@nixpkgs.nixlore.dev>
References: <437424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437424/commits/b53605b1ac589a5c8e9a6475ceb01657aa5afaed
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

util-linux now supports bind mounting symlinks over symlinks with mount --bind -o X-mount.nocanonicalize, so we should handle that as well.
---
 nixos/modules/system/etc/etc.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index 15387f261b2b..f0244d686742 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -312,7 +312,9 @@ in
                   ${
                     if config.system.etc.overlay.mutable then
                       ''
-                        if [[ -f "$mountPoint" ]]; then
+                        if [[ -L "$mountPoint" ]]; then
+                          ln -s . "$tmpMountPoint"
+                        elif [[ -f "$mountPoint" ]]; then
                           touch "$tmpMountPoint"
                         elif [[ -d "$mountPoint" ]]; then
                           mkdir -p "$tmpMountPoint"
@@ -326,7 +328,7 @@ in
                         fi
                       ''
                   }
-                mount --bind "$mountPoint" "$tmpMountPoint"
+                mount --bind -o X-mount.nocanonicalize "$mountPoint" "$tmpMountPoint"
               done
 
               # Move the new temporary /etc mount underneath the current /etc mount.
