From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/initrd-ssh: use inherit instead of broad with
Date: Fri, 05 Jun 2026 20:23:27 +0000
Message-ID: <528563.patch.026e714811a1@nixpkgs.nixlore.dev>
In-Reply-To: <528563@nixpkgs.nixlore.dev>
References: <528563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528563/commits/026e714811a120c9a2367a65d3743277df649ffe
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with lib; at the top of the file brings in the full lexical scope of lib.
which has performance implications on eval time
---
 nixos/modules/system/boot/initrd-ssh.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
index 7e53a7d93b7d..b6b75222b9b4 100644
--- a/nixos/modules/system/boot/initrd-ssh.nix
+++ b/nixos/modules/system/boot/initrd-ssh.nix
@@ -4,11 +4,25 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
-
+  inherit (lib)
+    concatMapStrings
+    concatStrings
+    concatStringsSep
+    escapeShellArg
+    flip
+    isString
+    listToAttrs
+    literalExpression
+    mkIf
+    mkOption
+    mkRemovedOptionModule
+    nameValuePair
+    optionalString
+    stringLength
+    substring
+    types
+    ;
   cfg = config.boot.initrd.network.ssh;
   shell = if cfg.shell == null then "/bin/ash" else cfg.shell;
   inherit (config.programs.ssh) package;
