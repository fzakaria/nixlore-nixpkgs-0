From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: don't prevent a degraded pool machine from booting
Date: Thu, 05 Mar 2026 23:44:14 +0000
Message-ID: <497025.patch.da3f26d9faaf@nixpkgs.nixlore.dev>
In-Reply-To: <497025@nixpkgs.nixlore.dev>
References: <497025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497025/commits/da3f26d9faafec9d0a78747a099188465376bce2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If eg: a mirror is missing one disk then we still want to boot up.
---
 nixos/modules/tasks/filesystems/zfs.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 91df1388a191..e33ca0954a23 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -100,6 +100,9 @@ let
         state="$("${zpoolCmd}" import -d "${devNodes}" 2>/dev/null | "${awkCmd}" "/pool: $pool/ { found = 1 }; /state:/ { if (found == 1) { print \$2; exit } }; END { if (found == 0) { print \"MISSING\" } }")"
         if [[ "$state" = "ONLINE" ]]; then
           return 0
+        elif [[ "$state" = "DEGRADED" ]]; then
+          echo "Pool $pool in state $state, but continuing to boot"
+          return 0
         else
           echo "Pool $pool in state $state, waiting"
           return 1
