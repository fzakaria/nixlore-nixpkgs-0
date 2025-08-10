From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ax25/axports: ax25 kernel module check
Date: Sun, 10 Aug 2025 18:37:33 +0000
Message-ID: <432588.patch.249a3dcd5e04@nixpkgs.nixlore.dev>
In-Reply-To: <432588@nixpkgs.nixlore.dev>
References: <432588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432588/commits/249a3dcd5e04fbb4b96bc6b8483c185be6002bfb
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ax25/axports.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/ax25/axports.nix b/nixos/modules/services/networking/ax25/axports.nix
index 257d7ee8c1c5..b0cf7aeb6ddc 100644
--- a/nixos/modules/services/networking/ax25/axports.nix
+++ b/nixos/modules/services/networking/ax25/axports.nix
@@ -115,6 +115,10 @@ in
 
   config = mkIf (enabledAxports != { }) {
 
+    system.requiredKernelConfig = [
+      (config.lib.kernelConfig.isEnabled "ax25")
+    ];
+
     environment.etc."ax25/axports" = {
       text = concatStringsSep "\n" (
         mapAttrsToList (
