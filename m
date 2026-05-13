From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixosTests.zfs: Test installer with systemd stage 1
Date: Wed, 13 May 2026 22:38:23 +0000
Message-ID: <519944.patch.4b45e5c778fa@nixpkgs.nixlore.dev>
In-Reply-To: <519944@nixpkgs.nixlore.dev>
References: <519944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519944/commits/4b45e5c778fab0f68932d649ad391401a8986d17
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/zfs.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index 2f78691c6cfa..418d7aeeda9b 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -238,6 +238,18 @@ in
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
