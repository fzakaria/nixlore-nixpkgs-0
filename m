From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openthread-border-router: switch to nftables firewall backend
Date: Fri, 18 Sep 2026 17:42:57 +0000
Message-ID: <564662.patch.68158e0c5bb8@nixpkgs.nixlore.dev>
In-Reply-To: <564662@nixpkgs.nixlore.dev>
References: <564662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564662/commits/68158e0c5bb867931618c001c65daef24f60c186
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-automation/openthread-border-router.nix | 12 ------------
 .../firewall-script.patch                        | 16 ----------------
 .../op/openthread-border-router/package.nix      | 10 +++++-----
 3 files changed, 5 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/op/openthread-border-router/firewall-script.patch

diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
index 5be4facce644..4d0c84e5b204 100644
--- a/nixos/modules/services/home-automation/openthread-border-router.nix
+++ b/nixos/modules/services/home-automation/openthread-border-router.nix
@@ -19,12 +19,6 @@ let
     "debug" = 7;
   };
   logLevel = lib.getAttr cfg.logLevel logLevelMappings;
-  # Use correct iptables for otbr-firewall (legacy vs nf-compat)
-  iptables =
-    let
-      inherit (config.networking) firewall;
-    in
-    if firewall.backend == "iptables" then firewall.package else pkgs.iptables;
 in
 {
   meta.maintainers = with lib.maintainers; [
@@ -221,7 +215,6 @@ in
         };
         serviceConfig = {
           Group = "otbr";
-          ExecStartPre = "${utils.escapeSystemdExecArg (lib.getExe' cfg.package "otbr-firewall")} start";
           ExecStart = lib.concatStringsSep " " (
             lib.concatLists [
               [
@@ -242,7 +235,6 @@ in
               (map utils.escapeSystemdExecArg cfg.extraArgs)
             ]
           );
-          ExecStopPost = "${utils.escapeSystemdExecArg (lib.getExe' cfg.package "otbr-firewall")} stop";
           KillMode = "mixed";
           Restart = "on-failure";
           RestartSec = 5;
@@ -280,10 +272,6 @@ in
             "CAP_NET_RAW"
           ];
         };
-        path = [
-          pkgs.ipset
-          iptables
-        ];
       };
 
       # Sync with: src/web/otbr-web.service.in
diff --git a/pkgs/by-name/op/openthread-border-router/firewall-script.patch b/pkgs/by-name/op/openthread-border-router/firewall-script.patch
deleted file mode 100644
index 013e5b18748b..000000000000
--- a/pkgs/by-name/op/openthread-border-router/firewall-script.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/script/otbr-firewall b/script/otbr-firewall
---- a/script/otbr-firewall
-+++ b/script/otbr-firewall
-@@ -38,12 +38,8 @@
- # Description:       This service sets up firewall for OTBR.
- ### END INIT INFO
- 
--THREAD_IF="wpan0"
- OTBR_FORWARD_INGRESS_CHAIN="OTBR_FORWARD_INGRESS"
- 
--. /lib/lsb/init-functions
--. /lib/init/vars.sh
--
- set -euxo pipefail
- 
- ipset_destroy_if_exist()
diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
index a2b96f332f8b..e417729167bd 100644
--- a/pkgs/by-name/op/openthread-border-router/package.nix
+++ b/pkgs/by-name/op/openthread-border-router/package.nix
@@ -12,6 +12,8 @@
   cjson,
   bashNonInteractive,
   buildNpmPackage,
+  libnftnl,
+  libmnl,
 }:
 let
   pname = "openthread-border-router";
@@ -39,11 +41,6 @@ stdenv.mkDerivation {
   strictDeps = true;
   __structuredAttrs = true;
 
-  patches = [
-    # Patch the firewall script so we can run it within the systemd start script
-    ./firewall-script.patch
-  ];
-
   nativeBuildInputs = [
     pkg-config
     cmake
@@ -62,6 +59,8 @@ stdenv.mkDerivation {
     dbus
     cjson
     (lib.getBin bashNonInteractive)
+    libnftnl
+    libmnl
   ];
 
   postInstall = ''
@@ -82,6 +81,7 @@ stdenv.mkDerivation {
     (lib.cmakeBool "OTBR_BORDER_ROUTING" true)
     (lib.cmakeBool "OTBR_DBUS" true)
     (lib.cmakeBool "OTBR_TREL" true)
+    (lib.cmakeBool "OTBR_NFTABLES" true)
 
     (lib.cmakeFeature "OTBR_VERSION" version)
     # otbr-agent aborts on startup with "Vendor name must be set." unless a vendor
