From: "N4CH723HR3R" <n4ch7@n3831.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/autoLuks: remove unneeded file
Date: Mon, 16 Feb 2026 10:05:07 +0000
Message-ID: <490986.patch.9438f6b391df@nixpkgs.nixlore.dev>
In-Reply-To: <490986@nixpkgs.nixlore.dev>
References: <490986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490986/commits/9438f6b391df45f537c5420748059252c1463762
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/nixops-autoluks.nix | 52 --------------------------
 nixos/modules/module-list.nix          |  1 -
 2 files changed, 53 deletions(-)
 delete mode 100644 nixos/modules/misc/nixops-autoluks.nix

diff --git a/nixos/modules/misc/nixops-autoluks.nix b/nixos/modules/misc/nixops-autoluks.nix
deleted file mode 100644
index 953fea7f38bc..000000000000
--- a/nixos/modules/misc/nixops-autoluks.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  config,
-  options,
-  lib,
-  ...
-}:
-let
-  path = [
-    "deployment"
-    "autoLuks"
-  ];
-  hasAutoLuksConfig = lib.hasAttrByPath path config && (lib.attrByPath path { } config) != { };
-
-  inherit (config.nixops) enableDeprecatedAutoLuks;
-in
-{
-  options.nixops.enableDeprecatedAutoLuks = lib.mkEnableOption "the deprecated NixOps AutoLuks module";
-
-  config = {
-    assertions = [
-      {
-        assertion = if hasAutoLuksConfig then hasAutoLuksConfig && enableDeprecatedAutoLuks else true;
-        message = ''
-          ⚠️  !!! WARNING !!! ⚠️
-
-            NixOps autoLuks is deprecated. The feature was never widely used and the maintenance did outgrow the benefit.
-            If you still want to use the module:
-              a) Please raise your voice in the issue tracking usage of the module:
-                 https://github.com/NixOS/nixpkgs/issues/62211
-              b) make sure you set the `_netdev` option for each of the file
-                 systems referring to block devices provided by the autoLuks module.
-
-                 ⚠️ If you do not set the option your system will not boot anymore! ⚠️
-
-                  {
-                    fileSystems."/secret" = { options = [ "_netdev" ]; };
-                  }
-
-              b) set the option >nixops.enableDeprecatedAutoLuks = true< to remove this error.
-
-
-            For more details read through the following resources:
-              - https://github.com/NixOS/nixops/pull/1156
-              - https://github.com/NixOS/nixpkgs/issues/47550
-              - https://github.com/NixOS/nixpkgs/issues/62211
-              - https://github.com/NixOS/nixpkgs/pull/61321
-        '';
-      }
-    ];
-  };
-
-}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9d81f8a6b674..928e9bd6eac5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -153,7 +153,6 @@
   ./misc/man-db.nix
   ./misc/mandoc.nix
   ./misc/meta.nix
-  ./misc/nixops-autoluks.nix
   ./misc/nixpkgs-flake.nix
   ./misc/nixpkgs.nix
   ./misc/passthru.nix
