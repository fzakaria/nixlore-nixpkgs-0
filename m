From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/48] nixos/stage-2: guard networking.{resolvconf,useHostResolvConf} reads with options check
Date: Tue, 07 Apr 2026 21:43:43 +0000
Message-ID: <507740.patch.738027959b03@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/738027959b0373a7fbd81cc62afc3397fd526cf7
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The useHostResolvConf helper reads options from resolvconf.nix and
network-interfaces.nix, which may not be loaded in minimal profiles.

Guard with 'options ? networking.{resolvconf,useHostResolvConf}' so the
real declared defaults (including the context-dependent
'networking.resolvconf.enable' default) are evaluated when those modules
are present, and the helper evaluates to false otherwise.
---
 nixos/modules/system/boot/stage-2.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
index 9b72391c20ac..9bc5c8db3155 100644
--- a/nixos/modules/system/boot/stage-2.nix
+++ b/nixos/modules/system/boot/stage-2.nix
@@ -1,6 +1,7 @@
 {
   config,
   lib,
+  options,
   pkgs,
   ...
 }:
@@ -9,7 +10,11 @@ with lib;
 
 let
 
-  useHostResolvConf = config.networking.resolvconf.enable && config.networking.useHostResolvConf;
+  useHostResolvConf =
+    options ? networking.resolvconf
+    && options ? networking.useHostResolvConf
+    && config.networking.resolvconf.enable
+    && config.networking.useHostResolvConf;
 
   bootStage2 = pkgs.replaceVarsWith {
     src = ./stage-2-init.sh;
