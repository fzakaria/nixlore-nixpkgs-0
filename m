From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimal-bootstrap: Honor config.contentAddressedByDefault
Date: Tue, 14 Apr 2026 20:51:20 +0000
Message-ID: <510094.patch.adcdb28c450d@nixpkgs.nixlore.dev>
In-Reply-To: <510094@nixpkgs.nixlore.dev>
References: <510094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510094/commits/adcdb28c450d26f23fb67832433fe3aba5b0d619
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/utils.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
index b974c08af984..180d55a91494 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  config,
   buildPlatform,
   callPackage,
   kaem,
@@ -7,6 +8,12 @@
   checkMeta,
 }:
 rec {
+  maybeContentAddressed = lib.optionalAttrs config.contentAddressedByDefault {
+    __contentAddressed = true;
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+
   derivationWithMeta =
     attrs:
     let
@@ -18,6 +25,7 @@ rec {
           inherit (buildPlatform) system;
           inherit (meta) name;
         }
+        // maybeContentAddressed
         // (removeAttrs attrs [
           "meta"
           "passthru"
