From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/tests/nextcloud: avoid nix dependency
Date: Mon, 17 Aug 2026 21:51:44 +0000
Message-ID: <553728.patch.88525bfa11de@nixpkgs.nixlore.dev>
In-Reply-To: <553728@nixpkgs.nixlore.dev>
References: <553728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553728/commits/88525bfa11def71537a2152d726ff069294f0ba4
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're removing nix from the default configuration for in-tree tests,
because most tests don't need it and it avoids unnecessary mass-retests.
---
 nixos/tests/nextcloud/basic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
index 6062e198269c..523678971643 100644
--- a/nixos/tests/nextcloud/basic.nix
+++ b/nixos/tests/nextcloud/basic.nix
@@ -116,8 +116,8 @@ runTest (
             )
 
             # Verify the local and remote copies of the file are identical.
-            client_hash = client.succeed("nix-hash testfile.bin").strip()
-            nextcloud_hash = nextcloud.succeed("nix-hash /var/lib/nextcloud-data/data/root/files/testfile.bin").strip()
+            client_hash = client.succeed("sha256sum <testfile.bin").strip()
+            nextcloud_hash = nextcloud.succeed("sha256sum </var/lib/nextcloud-data/data/root/files/testfile.bin").strip()
             t.assertEqual(client_hash, nextcloud_hash)
 
         with subtest("secrets"):
