From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/frigate: disable config check on ARM
Date: Tue, 19 Aug 2025 01:16:48 +0000
Message-ID: <434881.patch.932a20ef923f@nixpkgs.nixlore.dev>
In-Reply-To: <434881@nixpkgs.nixlore.dev>
References: <434881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434881/commits/932a20ef923f26dd54118189e78ae9ae7cd735f0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The onnxruntime library triggers a coredump when
/sys/devices/system/cpu/{possible,present} are
missing on aarch64-linux.
---
 nixos/modules/services/video/frigate.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 486521577c20..c63f3df3c063 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -197,9 +197,11 @@ in
 
     checkConfig = mkOption {
       type = bool;
-      default = pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform;
-      defaultText = literalExpression ''
+      default =
         pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform
+        && (!pkgs.stdenv.hostPlatform.isAarch64);
+      defaultText = literalExpression ''
+        pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform && !(pkgs.stdenv.hostPlaform.isAarch64)
       '';
       description = ''
         Whether to check the configuration at build time.
