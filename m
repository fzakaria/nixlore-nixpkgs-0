From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-channel: move stale-channel warning to preSwitchChecks
Date: Wed, 03 Jun 2026 16:56:36 +0000
Message-ID: <527658.patch.d0b9fc367207@nixpkgs.nixlore.dev>
In-Reply-To: <527658@nixpkgs.nixlore.dev>
References: <527658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527658/commits/d0b9fc367207baa87c91af729e2f6838a77e4ae4
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The standalone shellcheck test is dropped since we already shellcheck
the combined preSwitchChecks script.

Part of #475305.
---
 nixos/modules/config/nix-channel.nix          |  5 ++--
 .../config/nix-channel/activation-check.sh    | 21 ----------------
 .../config/nix-channel/pre-switch-check.sh    | 25 +++++++++++++++++++
 nixos/modules/config/nix-channel/test.nix     | 20 ---------------
 nixos/tests/all-tests.nix                     |  1 -
 5 files changed, 27 insertions(+), 45 deletions(-)
 delete mode 100644 nixos/modules/config/nix-channel/activation-check.sh
 create mode 100644 nixos/modules/config/nix-channel/pre-switch-check.sh
 delete mode 100644 nixos/modules/config/nix-channel/test.nix

diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index 515c3795a9fe..630474f70efe 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -11,7 +11,6 @@ let
   inherit (lib)
     mkIf
     mkOption
-    stringAfter
     types
     ;
 
@@ -98,8 +97,8 @@ in
       ''f /root/.nix-channels - - - - ${config.system.defaultChannel} nixos\n''
     ];
 
-    system.activationScripts.no-nix-channel = mkIf (!cfg.channel.enable) (
-      stringAfter [ "etc" "users" ] (builtins.readFile ./nix-channel/activation-check.sh)
+    system.preSwitchChecks.no-nix-channel = mkIf (!cfg.channel.enable) (
+      builtins.readFile ./nix-channel/pre-switch-check.sh
     );
   };
 }
diff --git a/nixos/modules/config/nix-channel/activation-check.sh b/nixos/modules/config/nix-channel/activation-check.sh
deleted file mode 100644
index 42b1b712d702..000000000000
--- a/nixos/modules/config/nix-channel/activation-check.sh
+++ /dev/null
@@ -1,21 +0,0 @@
-# shellcheck shell=bash
-
-explainChannelWarning=0
-if [[ -e "/root/.nix-defexpr/channels" ]]; then
-    warn '/root/.nix-defexpr/channels exists, but channels have been disabled.'
-    explainChannelWarning=1
-fi
-if [[ -e "/nix/var/nix/profiles/per-user/root/channels" ]]; then
-    warn "/nix/var/nix/profiles/per-user/root/channels exists, but channels have been disabled."
-    explainChannelWarning=1
-fi
-while IFS=: read -r _ _ _ _ _ home _ ; do
-    if [[ -n  "$home" && -e "$home/.nix-defexpr/channels" ]]; then
-        warn "$home/.nix-defexpr/channels exists, but channels have been disabled." 1>&2
-        explainChannelWarning=1
-    fi
-done < <(getent passwd)
-if [[ $explainChannelWarning -eq 1 ]]; then
-    echo "Due to https://github.com/NixOS/nix/issues/9574, Nix may still use these channels when NIX_PATH is unset." 1>&2
-    echo "Delete the above directory or directories to prevent this." 1>&2
-fi
diff --git a/nixos/modules/config/nix-channel/pre-switch-check.sh b/nixos/modules/config/nix-channel/pre-switch-check.sh
new file mode 100644
index 000000000000..b108244b07d3
--- /dev/null
+++ b/nixos/modules/config/nix-channel/pre-switch-check.sh
@@ -0,0 +1,25 @@
+warn() {
+    printf "\033[1;35mwarning:\033[0m %s\n" "$*" >&2
+}
+
+explainChannelWarning=0
+if [[ -e "/root/.nix-defexpr/channels" ]]; then
+    warn '/root/.nix-defexpr/channels exists, but channels have been disabled.'
+    explainChannelWarning=1
+fi
+if [[ -e "/nix/var/nix/profiles/per-user/root/channels" ]]; then
+    warn "/nix/var/nix/profiles/per-user/root/channels exists, but channels have been disabled."
+    explainChannelWarning=1
+fi
+while IFS=: read -r _ _ _ _ _ home _ ; do
+    if [[ -n  "$home" && -e "$home/.nix-defexpr/channels" ]]; then
+        warn "$home/.nix-defexpr/channels exists, but channels have been disabled."
+        explainChannelWarning=1
+    fi
+done < <(getent passwd)
+if [[ $explainChannelWarning -eq 1 ]]; then
+    echo "Due to https://github.com/NixOS/nix/issues/9574, Nix may still use these channels when NIX_PATH is unset." >&2
+    echo "Delete the above directory or directories to prevent this." >&2
+fi
+# This check is informational only and must never block a switch.
+true
diff --git a/nixos/modules/config/nix-channel/test.nix b/nixos/modules/config/nix-channel/test.nix
deleted file mode 100644
index 4692e01f12b1..000000000000
--- a/nixos/modules/config/nix-channel/test.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-# Run:
-#   nix-build -A nixosTests.nix-channel
-{ lib, testers }:
-let
-  inherit (lib) fileset;
-
-  runShellcheck = testers.shellcheck {
-    name = "activation-check";
-    src = fileset.toSource {
-      root = ./.;
-      fileset = fileset.unions [
-        ./activation-check.sh
-      ];
-    };
-  };
-
-in
-lib.recurseIntoAttrs {
-  inherit runShellcheck;
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1dea04b0c19a..fa2faafc5054 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1122,7 +1122,6 @@ in
   nimdow = runTest ./nimdow.nix;
   nipap = runTest ./web-apps/nipap.nix;
   nitter = runTest ./nitter.nix;
-  nix-channel = pkgs.callPackage ../modules/config/nix-channel/test.nix { };
   nix-config = runTest ./nix-config.nix;
   nix-daemon-firewall = runTest ./nix-daemon-firewall.nix;
   nix-daemon-unprivileged = runTest ./nix-daemon-unprivileged.nix;
