From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/userborn: bake sub{u,g}id placeholders on mutable /etc too
Date: Wed, 17 Jun 2026 10:11:03 +0000
Message-ID: <532606.patch.ebfdf629471b@nixpkgs.nixlore.dev>
In-Reply-To: <532606@nixpkgs.nixlore.dev>
References: <532606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532606/commits/ebfdf629471b34d15dfba4df1399c1cebbca2e36
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bind targets are needed whenever passwordFilesLocation != /etc,
not just on the immutable overlay. On a mutable overlay this lets
the bind land on the lowerdir without the refresh script touching a
file into the upperdir first; on perl /etc it just pre-creates the
target at activation. No behavioural change either way.
---
 nixos/modules/services/system/userborn.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index 1d19acdc2dda..49015a55eacf 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -90,8 +90,8 @@ let
           umount --lazy "$tmp"
           rm -rf "$tmp"
         else
-          # On a writable /etc the target may not exist yet on first run.
-          # On an immutable overlay it is provided as a baked-in placeholder.
+          # The target is provided via environment.etc; this is just a
+          # safety net for a manually-deleted file on a writable /etc.
           if [ ! -e "$dst" ]; then
             touch "$dst"
           fi
@@ -321,11 +321,9 @@ in
         )
       ))
 
-      (lib.mkIf (needsSubIdBind && immutableEtc) (
-        # Empty regular-file placeholders to bind-mount the real subuid/subgid
-        # onto. Symlinks would be rejected by newuidmap (O_NOFOLLOW). Only
-        # needed when /etc is read-only, otherwise the refresh script creates
-        # the target itself.
+      (lib.mkIf needsSubIdBind (
+        # Empty regular-file bind targets for the real subuid/subgid.
+        # Symlinks would be rejected by newuidmap (O_NOFOLLOW).
         lib.listToAttrs (
           lib.map (
             file:
