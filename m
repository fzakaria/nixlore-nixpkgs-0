From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.privatebin: rename node
Date: Mon, 16 Nov 2026 03:14:37 +0000
Message-ID: <588867.patch.43f436eb90b9@nixpkgs.nixlore.dev>
In-Reply-To: <588867@nixpkgs.nixlore.dev>
References: <588867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588867/commits/43f436eb90b90c4abce6337b67ad63e10ddd4f65
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/privatebin.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/privatebin.nix b/nixos/tests/privatebin.nix
index c920b6220084..c169b6cdfd0c 100644
--- a/nixos/tests/privatebin.nix
+++ b/nixos/tests/privatebin.nix
@@ -4,7 +4,7 @@
   name = "privatebin";
   meta.maintainers = [ lib.maintainers.savyajha ];
 
-  nodes.dataImporter =
+  nodes.privatebin =
     { ... }:
     {
       services.privatebin = {
@@ -14,8 +14,8 @@
     };
 
   testScript = ''
-    dataImporter.wait_for_unit("phpfpm-privatebin.service")
-    dataImporter.wait_for_unit("nginx.service")
-    dataImporter.succeed("curl -fvvv -Ls http://localhost/ | grep 'PrivateBin'")
+    privatebin.wait_for_unit("phpfpm-privatebin.service")
+    privatebin.wait_for_unit("nginx.service")
+    privatebin.succeed("curl -fvvv -Ls http://localhost/ | grep 'PrivateBin'")
   '';
 }
