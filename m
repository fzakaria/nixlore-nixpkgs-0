From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/switchable-system: skip pre-switch checks when empty
Date: Wed, 09 Dec 2026 19:00:45 +0000
Message-ID: <599980.patch.025c748cf1ca@nixpkgs.nixlore.dev>
In-Reply-To: <599980@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980/commits/025c748cf1caa81da0fdbb4f1d5dd1f495078df3
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/switchable-system.nix  | 6 +++++-
 pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs | 8 ++++++--
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
index 01d35b445831..9ae9c85d918a 100644
--- a/nixos/modules/system/activation/switchable-system.nix
+++ b/nixos/modules/system/activation/switchable-system.nix
@@ -57,7 +57,11 @@
             --set TOPLEVEL ''${!toplevelVar} \
             --set DISTRO_ID ${lib.escapeShellArg config.system.nixos.distroId} \
             --set INSTALL_BOOTLOADER ${lib.escapeShellArg config.system.build.installBootLoader} \
-            --set PRE_SWITCH_CHECK ${lib.escapeShellArg config.system.preSwitchChecksScript} \
+            --set PRE_SWITCH_CHECK ${
+              lib.escapeShellArg (
+                lib.optionalString (config.system.preSwitchChecks != { }) config.system.preSwitchChecksScript
+              )
+            } \
             ${
               lib.optionalString (
                 config.i18n.glibcLocales != null
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index 29ae3fa2b642..b69d1110a558 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -1832,7 +1832,9 @@ fn do_system_switch(action: Action) -> anyhow::Result<()> {
         .canonicalize()
         .unwrap_or_else(|_| PathBuf::from("/run/current-system"));
     let distro_id = required_env("DISTRO_ID")?;
-    let pre_switch_check = required_env("PRE_SWITCH_CHECK")?;
+    let pre_switch_check = std::env::var("PRE_SWITCH_CHECK")
+        .ok()
+        .filter(|value| !value.is_empty());
     let install_bootloader = required_env("INSTALL_BOOTLOADER")?;
     let new_systemd = PathBuf::from(required_env("SYSTEMD")?);
     let log_level = if std::env::var("STC_DEBUG").is_ok() {
@@ -1895,7 +1897,9 @@ fn do_system_switch(action: Action) -> anyhow::Result<()> {
         != "1"
     {
         check_switch_inhibitors(&old_toplevel, &toplevel, action)?;
-        do_pre_switch_check(&pre_switch_check, &toplevel, action)?;
+        if let Some(pre_switch_check) = &pre_switch_check {
+            do_pre_switch_check(pre_switch_check, &toplevel, action)?;
+        }
         log::debug!("Done performing pre-switch checks");
     }
 
