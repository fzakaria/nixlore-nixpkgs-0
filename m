From: "Yuki Sireneva" <sylfn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/pqos-wrapper: remove broken wrapper
Date: Wed, 13 May 2026 20:26:15 +0000
Message-ID: <519902.patch.a13fcf3bd21c@nixpkgs.nixlore.dev>
In-Reply-To: <519902@nixpkgs.nixlore.dev>
References: <519902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519902/commits/a13fcf3bd21c4f9f6f3cb0031e6a25ff6a248501
X-GitHub-Login: purplesyringa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper has never worked as intended
as it lacked setgid and necessary udev rules.
---
 nixos/modules/module-list.nix           |  1 -
 nixos/modules/programs/benchexec.nix    |  1 -
 nixos/modules/programs/pqos-wrapper.nix | 28 -------------------------
 nixos/modules/rename.nix                |  4 ++++
 4 files changed, 4 insertions(+), 30 deletions(-)
 delete mode 100644 nixos/modules/programs/pqos-wrapper.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 718fb29d4d8d..85cf4cfb25b0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -296,7 +296,6 @@
   ./programs/pay-respects.nix
   ./programs/plotinus.nix
   ./programs/pmount.nix
-  ./programs/pqos-wrapper.nix
   ./programs/projecteur.nix
   ./programs/proxychains.nix
   ./programs/pulseview.nix
diff --git a/nixos/modules/programs/benchexec.nix b/nixos/modules/programs/benchexec.nix
index 322da3450f92..e60f657e4788 100644
--- a/nixos/modules/programs/benchexec.nix
+++ b/nixos/modules/programs/benchexec.nix
@@ -85,7 +85,6 @@ in
     # See <https://github.com/sosy-lab/benchexec/blob/3.18/doc/INSTALL.md#requirements>.
     programs = {
       cpu-energy-meter.enable = lib.mkDefault true;
-      pqos-wrapper.enable = lib.mkDefault true;
     };
 
     # See <https://github.com/sosy-lab/benchexec/blob/3.18/doc/INSTALL.md#kernel-requirements>.
diff --git a/nixos/modules/programs/pqos-wrapper.nix b/nixos/modules/programs/pqos-wrapper.nix
deleted file mode 100644
index 06fe81c0b1b2..000000000000
--- a/nixos/modules/programs/pqos-wrapper.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.programs.pqos-wrapper;
-in
-{
-  options.programs.pqos-wrapper = {
-    enable = lib.mkEnableOption "PQoS Wrapper for BenchExec";
-    package = lib.mkPackageOption pkgs "pqos-wrapper" { };
-  };
-
-  config = lib.mkIf cfg.enable {
-    hardware.cpu.x86.msr.enable = true;
-
-    security.wrappers.${cfg.package.meta.mainProgram} = {
-      owner = "nobody";
-      group = config.hardware.cpu.x86.msr.group;
-      source = lib.getExe cfg.package;
-      capabilities = "cap_sys_rawio=eip";
-    };
-  };
-
-  meta.maintainers = with lib.maintainers; [ lorenzleutgeb ];
-}
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index a66a9bd5b929..5dbd2a2d09f2 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -82,6 +82,10 @@ in
       "programs"
       "gnome-documents"
     ] "The corresponding package was removed from nixpkgs.")
+    (mkRemovedOptionModule [
+      "programs"
+      "pqos-wrapper"
+    ] "The corresponding package was removed from nixpkgs.") # added 2026-05-13
     (mkRemovedOptionModule
       [
         "services"
