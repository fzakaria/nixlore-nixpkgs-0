From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netdata: fix module when `withSystemdJournal = false`
Date: Sat, 19 Jul 2025 12:07:33 +0000
Message-ID: <426653.patch.62d7be2954fa@nixpkgs.nixlore.dev>
In-Reply-To: <426653@nixpkgs.nixlore.dev>
References: <426653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426653/commits/62d7be2954faec9004731d65db5832b278abfb4b
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/netdata.nix | 17 +++++++++--------
 pkgs/tools/system/netdata/default.nix         |  7 ++++++-
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 50ef82f8cbf2..b7c8f4b42ba9 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -447,14 +447,6 @@ in
         permissions = "u+rx,g+x,o-rwx";
       };
 
-      "systemd-journal.plugin" = {
-        source = "${cfg.package}/libexec/netdata/plugins.d/systemd-journal.plugin.org";
-        capabilities = "cap_dac_read_search,cap_syslog+ep";
-        owner = cfg.user;
-        group = cfg.group;
-        permissions = "u+rx,g+x,o-rwx";
-      };
-
       "slabinfo.plugin" = {
         source = "${cfg.package}/libexec/netdata/plugins.d/slabinfo.plugin.org";
         capabilities = "cap_dac_override+ep";
@@ -490,6 +482,15 @@ in
         group = cfg.group;
         permissions = "u+rx,g+x,o-rwx";
       };
+    }
+    // lib.optionalAttrs (cfg.package.withSystemdJournal) {
+      "systemd-journal.plugin" = {
+        source = "${cfg.package}/libexec/netdata/plugins.d/systemd-journal.plugin.org";
+        capabilities = "cap_dac_read_search,cap_syslog+ep";
+        owner = cfg.user;
+        group = cfg.group;
+        permissions = "u+rx,g+x,o-rwx";
+      };
     };
 
     security.pam.loginLimits = [
diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index d795ce8c6076..321ecd2a4924 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -276,7 +276,12 @@ stdenv.mkDerivation (finalAttrs: {
           license = lib.licenses.gpl3Only;
         };
       }).goModules;
-    inherit withIpmi withNetworkViewer withNdsudo;
+    inherit
+      withIpmi
+      withNdsudo
+      withNetworkViewer
+      withSystemdJournal
+      ;
     tests.netdata = nixosTests.netdata;
   };
 
