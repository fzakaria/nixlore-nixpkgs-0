From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] portmaster: also disable manual binary updates
Date: Mon, 19 Oct 2026 13:09:34 +0000
Message-ID: <575990.patch.74ad162e719f@nixpkgs.nixlore.dev>
In-Reply-To: <575990@nixpkgs.nixlore.dev>
References: <575990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575990/commits/74ad162e719fbad70ed4a7e8de12d3a39ede48d8
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch only turned off the automatic check for software updates.
"Check for Updates" in the UI, the updates/check and updates/apply API
endpoints and `portmaster-core update` still ran the binary updater. It
downloaded binaries into the data directory and offered an "Upgrade
Now" that can't work, because Nix manages the binaries.

Make these paths update only the intel data. The updates/from-url
endpoint is left alone, upstream removes it in 2.2.5.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 .../portmaster/disable-software-updates.patch | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/pkgs/by-name/po/portmaster/disable-software-updates.patch b/pkgs/by-name/po/portmaster/disable-software-updates.patch
index a98e3eab6fe3..c6216e1526a2 100644
--- a/pkgs/by-name/po/portmaster/disable-software-updates.patch
+++ b/pkgs/by-name/po/portmaster/disable-software-updates.patch
@@ -1,3 +1,61 @@
+diff --git a/cmds/cmdbase/update.go b/cmds/cmdbase/update.go
+--- a/cmds/cmdbase/update.go
++++ b/cmds/cmdbase/update.go
+@@ -34,33 +34,22 @@ func update(cmd *cobra.Command, args []string) error {
+ 
+ 	// Create updaters.
+ 	instance := &updateDummyInstance{}
+-	binaryUpdateConfig, intelUpdateConfig, err := service.MakeUpdateConfigs(SvcConfig)
++	_, intelUpdateConfig, err := service.MakeUpdateConfigs(SvcConfig)
+ 	if err != nil {
+ 		return fmt.Errorf("init updater config: %w", err)
+ 	}
+-	binaryUpdates, err := updates.New(instance, "Binary Updater", *binaryUpdateConfig)
+-	if err != nil {
+-		return fmt.Errorf("configure binary updates: %w", err)
+-	}
+ 	intelUpdates, err := updates.New(instance, "Intel Updater", *intelUpdateConfig)
+ 	if err != nil {
+ 		return fmt.Errorf("configure intel updates: %w", err)
+ 	}
+ 
+-	// Force update all.
+-	binErr := binaryUpdates.ForceUpdate()
+-	if binErr != nil {
+-		slog.Error("binary update failed", "err", binErr)
+-	}
++	// Force update intel data. Nix manages the binaries.
+ 	intelErr := intelUpdates.ForceUpdate()
+ 	if intelErr != nil {
+ 		slog.Error("intel update failed", "err", intelErr)
+ 	}
+ 
+ 	// Return error.
+-	if binErr != nil {
+-		return fmt.Errorf("binary update failed: %w", binErr)
+-	}
+ 	if intelErr != nil {
+ 		return fmt.Errorf("intel update failed: %w", intelErr)
+ 	}
+diff --git a/service/core/api.go b/service/core/api.go
+--- a/service/core/api.go
++++ b/service/core/api.go
+@@ -128,7 +128,6 @@ func registerAPIEndpoints() error {
+ 		WriteMethod: "POST",
+ 		Write:       api.PermitUser,
+ 		ActionFunc: func(ar *api.Request) (string, error) {
+-			module.instance.BinaryUpdates().TriggerUpdateCheck()
+ 			module.instance.IntelUpdates().TriggerUpdateCheck()
+ 			return "update check triggered", nil
+ 		},
+@@ -142,7 +141,6 @@ func registerAPIEndpoints() error {
+ 		WriteMethod: "POST",
+ 		Write:       api.PermitUser,
+ 		ActionFunc: func(ar *api.Request) (string, error) {
+-			module.instance.BinaryUpdates().TriggerApplyUpdates()
+ 			module.instance.IntelUpdates().TriggerApplyUpdates()
+ 			return "upgrade triggered", nil
+ 		},
 diff --git a/service/core/update_config.go b/service/core/update_config.go
 --- a/service/core/update_config.go
 +++ b/service/core/update_config.go
