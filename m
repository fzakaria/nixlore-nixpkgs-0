From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] act: add nixos test to passthru.tests
Date: Tue, 04 Aug 2026 06:18:31 +0000
Message-ID: <549034.patch.4d033324ff81@nixpkgs.nixlore.dev>
In-Reply-To: <549034@nixpkgs.nixlore.dev>
References: <549034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549034/commits/4d033324ff8140699c67ae348e7753c9e3af38e9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/act/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/act/package.nix b/pkgs/by-name/ac/act/package.nix
index c06d1a1d2dc3..488a5fe01694 100644
--- a/pkgs/by-name/ac/act/package.nix
+++ b/pkgs/by-name/ac/act/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   testers,
   nix-update-script,
+  nixosTests,
   act,
 }:
 buildGoModule (finalAttrs: {
@@ -28,8 +29,11 @@ buildGoModule (finalAttrs: {
   ];
 
   passthru = {
-    tests.version = testers.testVersion {
-      package = act;
+    tests = {
+      inherit (nixosTests) act;
+      version = testers.testVersion {
+        package = act;
+      };
     };
 
     updateScript = nix-update-script { };
