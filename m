From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixosTests.zfs: Fix broken tests
Date: Thu, 14 May 2026 08:36:32 +0000
Message-ID: <520044.patch.f68846ad48f5@nixpkgs.nixlore.dev>
In-Reply-To: <520044@nixpkgs.nixlore.dev>
References: <520044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520044/commits/f68846ad48f5884318ccd42be1edd5d727b9a686
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken in 5e0a4d739ddd85e045e684a74660b6f8e0b9f705.

(cherry picked from commit f165a42ec0ce7c7542542e058e4a019dff36df74)
---
 nixos/tests/zfs.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index 5a7c493e42b1..0a80905e39a0 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -225,8 +225,17 @@ in
     enableSystemdStage1 = true;
   };
 
-  installerBoot = (import ./installer.nix { inherit system; }).separateBootZfs;
-  installer = (import ./installer.nix { inherit system; }).zfsroot;
+  installerBoot =
+    (import ./installer.nix {
+      inherit system;
+      systemdStage1 = false;
+    }).separateBootZfs;
+
+  installer =
+    (import ./installer.nix {
+      inherit system;
+      systemdStage1 = false;
+    }).zfsroot;
 
   expand-partitions = makeTest {
     name = "multi-disk-zfs";
