From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] overlayfs: ensure upperdir and workdir are only prefixed when set
Date: Tue, 23 Sep 2025 08:22:49 +0000
Message-ID: <445453.patch.1ed7661b6c83@nixpkgs.nixlore.dev>
In-Reply-To: <445453@nixpkgs.nixlore.dev>
References: <445453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445453/commits/1ed7661b6c833298854027db2baaf3bfdd926269
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a boot-time failure when mounting OverlayFS with multiple lowerdirs
and an upperdir, by properly handling null upperdir/workdir values
when calculating their prefixed paths. This ensures the preMountService
only runs when these directories exist.

Fixes: https://github.com/NixOS/nixpkgs/issues/445364
---
 nixos/modules/tasks/filesystems/overlayfs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
index 7a2ddab96dca..989ccf6700b1 100644
--- a/nixos/modules/tasks/filesystems/overlayfs.nix
+++ b/nixos/modules/tasks/filesystems/overlayfs.nix
@@ -30,8 +30,8 @@ let
       escapedMountpoint = utils.escapeSystemdPath (prefix + fs.mountPoint);
       mountUnit = "${escapedMountpoint}.mount";
 
-      upperdir = prefix + fs.overlay.upperdir;
-      workdir = prefix + fs.overlay.workdir;
+      upperdir = if config.overlay.upperdir != null then prefix + config.overlay.upperdir else null;;
+      workdir =  if config.overlay.workdir != null then prefix + config.overlay.workdir else null;;
     in
     lib.mkIf (fs.overlay.upperdir != null) {
       "rw-${escapedMountpoint}" = {
