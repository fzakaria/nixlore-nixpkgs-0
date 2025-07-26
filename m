From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.firefly-iii: Added meta.platforms so that tests are skipped appropriately
Date: Sat, 26 Jul 2025 16:08:16 +0000
Message-ID: <428630.patch.3b5f0b9ca655@nixpkgs.nixlore.dev>
In-Reply-To: <428630@nixpkgs.nixlore.dev>
References: <428630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428630/commits/3b5f0b9ca6552aa8b52b7477014f6fdd99f060fd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91a1beec911855511f3ed8e999faf3d82a16450d)
---
 nixos/tests/firefly-iii.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/firefly-iii.nix b/nixos/tests/firefly-iii.nix
index 35a695a057ac..bc55b689cf8e 100644
--- a/nixos/tests/firefly-iii.nix
+++ b/nixos/tests/firefly-iii.nix
@@ -6,7 +6,10 @@ let
 in
 {
   name = "firefly-iii";
-  meta.maintainers = [ lib.maintainers.savyajha ];
+  meta = {
+    maintainers = [ lib.maintainers.savyajha ];
+    platforms = lib.platforms.linux;
+  };
 
   nodes.fireflySqlite =
     { config, ... }:
