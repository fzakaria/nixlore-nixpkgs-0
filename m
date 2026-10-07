From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/41] systemd: work around rebuild count
Date: Wed, 07 Oct 2026 23:01:10 +0000
Message-ID: <571530.patch.c3adfa486d5a@nixpkgs.nixlore.dev>
In-Reply-To: <571530@nixpkgs.nixlore.dev>
References: <571530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571530/commits/c3adfa486d5a58aec777819c2de42f3b22fef80e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't set meson flags for nsresourced/mountfsd to avoid rebuilds of
pkgs.systemd. Will be reverted on staging.

This gives 1840 rebuilds compare to upstream/master.
---
 pkgs/os-specific/linux/systemd/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 16b3be82a8f0..b2e9e731c107 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -552,8 +552,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "hwdb" withHwdb)
     (lib.mesonBool "timedated" withTimedated)
     (lib.mesonBool "timesyncd" withTimesyncd)
-    (lib.mesonBool "nsresourced" withNsresourced)
-    (lib.mesonBool "mountfsd" withMountfsd)
     (lib.mesonBool "userdb" withUserDb)
     (lib.mesonBool "coredump" withCoredump)
     (lib.mesonBool "firstboot" withFirstboot)
@@ -571,6 +569,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "smack" true)
     (lib.mesonBool "b_pie" true)
   ]
+  ++ lib.optionals withNsresourced [
+    (lib.mesonBool "nsresourced" withNsresourced)
+  ]
+  ++ lib.optionals withMountfsd [
+    (lib.mesonBool "mountfsd" withMountfsd)
+  ]
   ++ lib.optionals (withLibBPF && vmlinux-btf != null) [
     (lib.mesonOption "vmlinux-h" "provided")
     (lib.mesonOption "vmlinux-h-path" "${vmlinux-btf}/vmlinux.h")
