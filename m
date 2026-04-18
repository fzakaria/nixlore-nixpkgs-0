From: "b5e596" <275270624+b5e596@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lute: add update script
Date: Sat, 18 Apr 2026 10:54:30 +0000
Message-ID: <511134.patch.6cd2088d0019@nixpkgs.nixlore.dev>
In-Reply-To: <511134@nixpkgs.nixlore.dev>
References: <511134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511134/commits/6cd2088d0019f6e44886973a13fd60a808cfd285
X-GitHub-Login: b5e596
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lute/package.nix |  2 ++
 pkgs/by-name/lu/lute/update.nu   | 45 ++++++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100755 pkgs/by-name/lu/lute/update.nu

diff --git a/pkgs/by-name/lu/lute/package.nix b/pkgs/by-name/lu/lute/package.nix
index 1aacf26af541..72310e2c97bb 100644
--- a/pkgs/by-name/lu/lute/package.nix
+++ b/pkgs/by-name/lu/lute/package.nix
@@ -127,6 +127,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r ../batteries $out/share
   '';
 
+  passthru.updateScript = ./update.nu;
+
   meta = {
     description = "Standalone Luau runtime for general-purpose programming";
     homepage = "https://lute.luau.org";
diff --git a/pkgs/by-name/lu/lute/update.nu b/pkgs/by-name/lu/lute/update.nu
new file mode 100755
index 000000000000..3495625b0232
--- /dev/null
+++ b/pkgs/by-name/lu/lute/update.nu
@@ -0,0 +1,45 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i nu -p nushell semver-tool nurl nixfmt common-updater-scripts
+
+# MAINTENANCE NOTES:
+# - keep the DEPENDENCIES list in sync with the derivation
+
+let DEPENDENCIES = [
+    "uSockets.tune"
+    "uWebSockets.tune"
+    "luau.tune"
+]
+
+let latest_version = http get https://api.github.com/repos/luau-lang/lute/releases
+| where prerelease == false
+| sort-by created_at
+| last
+
+let latest_version_name = $latest_version.tag_name | str trim --char "v" --left
+let current_version_name = $env.UPDATE_NIX_OLD_VERSION
+
+if (^semver compare $current_version_name $latest_version_name) != "-1" {
+    # same or older version, exit early
+    exit 0
+}
+
+let package_dir = $env.PWD | path join "pkgs/by-name/lu/lute"
+
+# Update package.nix
+^update-source-version lute $latest_version_name
+
+# Update deps.nix
+^git clone https://github.com/luau-lang/lute --branch $"v($latest_version_name)" --depth 1
+cd lute/extern
+
+let dependencies = (ls | sort-by name) | where $it.name in $DEPENDENCIES | each {|file|
+  let tune = open $file.name | from toml | get "dependency"
+  let attr_name = $file.name | path parse | get "stem"
+
+  let output = ^nurl $tune.remote $tune.revision --fetcher fetchFromGitHub
+  $"{name = \"($attr_name)\"; path = ($output);}"
+}
+
+let deps_file = $"{linkFarm, fetchFromGitHub}: linkFarm \"lute-deps\" [($dependencies | str join)]"
+
+$deps_file | ^nixfmt | save $"($package_dir)/deps.nix" --force
