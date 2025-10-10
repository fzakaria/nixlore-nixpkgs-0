From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: make the NixOS tests for openssh test the actual derivation being built
Date: Fri, 10 Oct 2025 15:46:51 +0000
Message-ID: <450716.patch.3ba43bda1d57@nixpkgs.nixlore.dev>
In-Reply-To: <450716@nixpkgs.nixlore.dev>
References: <450716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450716/commits/3ba43bda1d574f441500c2b4d89d00c5e61d5e86
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix | 28 ++++++++++++++++--------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index ccf4964539cc..5b672b6d6b7a 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -235,15 +235,25 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit withKerberos;
-    tests = {
-      borgbackup-integration = nixosTests.borgbackup;
-      nixosTest = nixosTests.openssh;
-      initrd-network-openssh = nixosTests.initrd-network-ssh;
-      openssh = finalAttrs.finalPackage.overrideAttrs (previousAttrs: {
-        pname = previousAttrs.pname + "-test";
-        doCheck = true;
-      });
-    };
+    tests =
+      let
+        withThisSsh =
+          test:
+          test.extendNixOS {
+            module = {
+              services.openssh.package = lib.mkForce finalAttrs.finalPackage;
+            };
+          };
+      in
+      {
+        borgbackup-integration = withThisSsh nixosTests.borgbackup;
+        nixosTest = withThisSsh nixosTests.openssh;
+        initrd-network-openssh = withThisSsh nixosTests.initrd-network-ssh;
+        openssh = finalAttrs.finalPackage.overrideAttrs (previousAttrs: {
+          pname = previousAttrs.pname + "-test";
+          doCheck = true;
+        });
+      };
   };
 
   meta = {
