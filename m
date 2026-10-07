From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vmTools.runInLinuxVM: quiet virtiofsd
Date: Wed, 07 Oct 2026 22:16:16 +0000
Message-ID: <571522.patch.006b767b2eb2@nixpkgs.nixlore.dev>
In-Reply-To: <571522@nixpkgs.nixlore.dev>
References: <571522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571522/commits/006b767b2eb2a4a3e9c19aa15317b600cc66a542
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every VM printed ten virtiofsd lines: two warnings that file handles
could not be used, which needs CAP_DAC_READ_SEARCH and so always falls
back inside a build, and three connect/disconnect messages per daemon.

Ask for O_PATH file descriptors directly with --inode-file-handles=never,
which is what it fell back to anyway, and log at warn rather than info.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/build-support/vm/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index fdd10e2b5b7b..4de827e73102 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -317,8 +317,10 @@ let
       ''${diskImage:+diskImage=$diskImage}
       # GitHub Actions runners seems to not allow installing seccomp filter: https://github.com/rcambrj/nix-pi-loader/issues/1#issuecomment-2605497516
       # Since we are running in a sandbox already, the difference between seccomp and none is minimal
-      ${virtiofsd}/bin/virtiofsd --xattr --socket-path virtio-store.sock --sandbox none --seccomp none --shared-dir "${storeDir}" &
-      ${virtiofsd}/bin/virtiofsd --xattr --socket-path virtio-xchg.sock --sandbox none --seccomp none --shared-dir xchg &
+      # File handles need CAP_DAC_READ_SEARCH, which a build never has, so do not try them; and only
+      # log what might need attention, not every connect and disconnect.
+      ${virtiofsd}/bin/virtiofsd --xattr --socket-path virtio-store.sock --sandbox none --seccomp none --inode-file-handles=never --log-level warn --shared-dir "${storeDir}" &
+      ${virtiofsd}/bin/virtiofsd --xattr --socket-path virtio-xchg.sock --sandbox none --seccomp none --inode-file-handles=never --log-level warn --shared-dir xchg &
 
       # Wait until virtiofsd has created these sockets to avoid race condition.
       until [[ -e virtio-store.sock ]]; do ${coreutils}/bin/sleep 0.1; done
