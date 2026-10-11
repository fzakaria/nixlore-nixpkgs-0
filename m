From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "systemd: work around rebuild count"
Date: Sun, 11 Oct 2026 06:26:55 +0000
Message-ID: <572717.patch.6fde2b85eb76@nixpkgs.nixlore.dev>
In-Reply-To: <572717@nixpkgs.nixlore.dev>
References: <572717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572717/commits/6fde2b85eb76d1b5456815f70a58928470d1c19e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c3adfa486d5a58aec777819c2de42f3b22fef80e.
---
 pkgs/os-specific/linux/systemd/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 5e828d93970e..312dcb408667 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -542,6 +542,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "hwdb" withHwdb)
     (lib.mesonBool "timedated" withTimedated)
     (lib.mesonBool "timesyncd" withTimesyncd)
+    (lib.mesonBool "nsresourced" withNsresourced)
+    (lib.mesonBool "mountfsd" withMountfsd)
     (lib.mesonBool "userdb" withUserDb)
     (lib.mesonBool "coredump" withCoredump)
     (lib.mesonBool "firstboot" withFirstboot)
@@ -559,12 +561,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "smack" true)
     (lib.mesonBool "b_pie" true)
   ]
-  ++ lib.optionals withNsresourced [
-    (lib.mesonBool "nsresourced" withNsresourced)
-  ]
-  ++ lib.optionals withMountfsd [
-    (lib.mesonBool "mountfsd" withMountfsd)
-  ]
   ++ lib.optionals (withLibBPF && vmlinux-btf != null) [
     (lib.mesonOption "vmlinux-h" "provided")
     (lib.mesonOption "vmlinux-h-path" "${vmlinux-btf}/vmlinux.h")
