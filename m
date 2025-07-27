From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] tailscale: re-enable `packet_filter_test.go`
Date: Sun, 27 Jul 2025 13:34:13 +0000
Message-ID: <428837.patch.65c9be4873c2@nixpkgs.nixlore.dev>
In-Reply-To: <428837@nixpkgs.nixlore.dev>
References: <428837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428837/commits/65c9be4873c28849513fe4311feb27a7389a8960
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Kenichi Kamiya <kachick1@gmail.com>
(cherry picked from commit 69984d594fc4d175fd0cf0762f98801dc598b99d)
---
 pkgs/by-name/ta/tailscale/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index b58edfae578c..ccae652c2c6e 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -95,12 +95,10 @@ buildGoModule {
     # want but also limits the tests
     unset subPackages
 
-    # several tests hang
-    rm tsnet/tsnet_test.go
-
-    # new test, probably missing import
-    # reported: https://github.com/tailscale/tailscale/issues/16051
-    rm tsnet/packet_filter_test.go
+    # several tests hang, but keeping the file for tsnet/packet_filter_test.go
+    # packet_filter_test issue: https://github.com/tailscale/tailscale/issues/16051
+    substituteInPlace tsnet/tsnet_test.go \
+      --replace-fail 'func Test' 'func skippedTest'
   '';
 
   checkFlags =
@@ -147,6 +145,9 @@ buildGoModule {
         # timeout 10m
         "TestTaildropIntegration"
         "TestTaildropIntegration_Fresh"
+
+        # context deadline exceeded
+        "TestPacketFilterFromNetmap"
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # syscall default route interface en0 differs from netstat
