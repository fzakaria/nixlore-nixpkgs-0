From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixosTests.zfs: Test installer with systemd stage 1
Date: Thu, 14 May 2026 08:36:33 +0000
Message-ID: <520044.patch.451405fdcf20@nixpkgs.nixlore.dev>
In-Reply-To: <520044@nixpkgs.nixlore.dev>
References: <520044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520044/commits/451405fdcf20310079bfb33d0339478c9e765551
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4b45e5c778fab0f68932d649ad391401a8986d17)
---
 nixos/tests/zfs.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index 0a80905e39a0..ebe9335ee87d 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -237,6 +237,18 @@ in
       systemdStage1 = false;
     }).zfsroot;
 
+  installerBootWithSystemdStage1 =
+    (import ./installer.nix {
+      inherit system;
+      systemdStage1 = true;
+    }).separateBootZfs;
+
+  installerWithSystemdStage1 =
+    (import ./installer.nix {
+      inherit system;
+      systemdStage1 = true;
+    }).zfsroot;
+
   expand-partitions = makeTest {
     name = "multi-disk-zfs";
     nodes = {
