From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] portmaster: regenerate patches with context
Date: Mon, 19 Oct 2026 13:09:33 +0000
Message-ID: <575990.patch.9191543d515c@nixpkgs.nixlore.dev>
In-Reply-To: <575990@nixpkgs.nixlore.dev>
References: <575990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575990/commits/9191543d515ceacb0f62086aa7ef3589aefd2025
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both patches had hunks without context lines, so they were applied
wherever the line numbers pointed. After an upstream change that moves
these lines, the hunk meant for the software updates option could turn
off intel updates instead, without any error.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 .../portmaster/allow-read-only-bin-dir.patch  |  8 ++++++-
 .../portmaster/disable-software-updates.patch | 23 ++++++++++++++++---
 2 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/portmaster/allow-read-only-bin-dir.patch b/pkgs/by-name/po/portmaster/allow-read-only-bin-dir.patch
index 8ea610ba41fd..7375fe490af1 100644
--- a/pkgs/by-name/po/portmaster/allow-read-only-bin-dir.patch
+++ b/pkgs/by-name/po/portmaster/allow-read-only-bin-dir.patch
@@ -1,7 +1,10 @@
 diff --git a/base/utils/fs.go b/base/utils/fs.go
 --- a/base/utils/fs.go
 +++ b/base/utils/fs.go
-@@ -26,0 +27,7 @@ func EnsureDirectory(path string, perm FSPermission) error {
+@@ -24,6 +24,13 @@ func EnsureDirectory(path string, perm FSPermission) error {
+ 		// file exists
+ 		if f.IsDir() {
+ 			// directory exists, check permissions
 +			//
 +			// Public read-only directories are valid executable artifact
 +			// directories. In particular, --bin-dir is documented to support
@@ -9,3 +12,6 @@ diff --git a/base/utils/fs.go b/base/utils/fs.go
 +			if perm == PublicReadExecPermission && f.Mode().Perm() == 0o555 {
 +				return nil
 +			}
+ 			if isWindows {
+ 				// Ignore windows permission error. For none admin users it will always fail.
+ 				_ = SetFilePermission(path, perm)
diff --git a/pkgs/by-name/po/portmaster/disable-software-updates.patch b/pkgs/by-name/po/portmaster/disable-software-updates.patch
index 62fa0023a9a0..a98e3eab6fe3 100644
--- a/pkgs/by-name/po/portmaster/disable-software-updates.patch
+++ b/pkgs/by-name/po/portmaster/disable-software-updates.patch
@@ -1,12 +1,29 @@
 diff --git a/service/core/update_config.go b/service/core/update_config.go
 --- a/service/core/update_config.go
 +++ b/service/core/update_config.go
-@@ -86 +86 @@ func registerUpdateConfig() error {
+@@ -83,7 +83,7 @@ func registerUpdateConfig() error {
+ 		ExpertiseLevel:  config.ExpertiseLevelExpert,
+ 		ReleaseLevel:    config.ReleaseLevelStable,
+ 		RequiresRestart: false,
 -		DefaultValue:    true,
 +		DefaultValue:    false,
-@@ -119 +119 @@ func initUpdateConfig() {
+ 		Annotations: config.Annotations{
+ 			config.DisplayOrderAnnotation: -12,
+ 			config.CategoryAnnotation:     "Updates",
+@@ -116,7 +116,7 @@ func registerUpdateConfig() error {
+ 
+ func initUpdateConfig() {
+ 	releaseChannel = config.Concurrent.GetAsString(ReleaseChannelKey, ReleaseChannelStable)
 -	enableSoftwareUpdates = config.Concurrent.GetAsBool(enableSoftwareUpdatesKey, true)
 +	enableSoftwareUpdates = config.Concurrent.GetAsBool(enableSoftwareUpdatesKey, false)
-@@ -132 +132 @@ func configureUpdates() {
+ 	enableIntelUpdates = config.Concurrent.GetAsBool(enableIntelUpdatesKey, true)
+ 
+ 	initialReleaseChannel = releaseChannel()
+@@ -129,6 +129,6 @@ func initUpdateConfig() {
+ }
+ 
+ func configureUpdates() {
 -	module.instance.BinaryUpdates().Configure(enableSoftwareUpdates(), configure.GetBinaryUpdateURLs(releaseChannel()))
 +	module.instance.BinaryUpdates().Configure(false, configure.GetBinaryUpdateURLs(releaseChannel()))
+ 	module.instance.IntelUpdates().Configure(enableIntelUpdates(), configure.DefaultIntelIndexURLs)
+ }
