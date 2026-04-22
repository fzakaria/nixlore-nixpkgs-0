From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] switch-to-configuration-ng: Escape unit paths in drop-in glob
Date: Wed, 22 Apr 2026 11:44:06 +0000
Message-ID: <512360.patch.575bbbbc76d5@nixpkgs.nixlore.dev>
In-Reply-To: <512360@nixpkgs.nixlore.dev>
References: <512360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512360/commits/575bbbbc76d5ef0b272127cc871ad7108477b9e2
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unit names may contain backslashes (e.g. from systemd-escape) and the
toplevel path is user-influenced; both were previously fed unescaped
into glob() where they could be misinterpreted as metacharacters and
silently match nothing.

Factor the pattern into a helper that escapes the path prefix and use
it at all four call sites.
---
 .../sw/switch-to-configuration-ng/src/main.rs | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index 5145b54b5a19..4d243693eaa6 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -410,6 +410,14 @@ fn parse_systemd_ini(data: &mut UnitInfo, mut unit_file: impl Read) -> Result<()
     Ok(())
 }
 
+/// Glob for `<unit_path>.d/*.conf`, escaping any glob metacharacters in the
+/// path prefix so unit names containing e.g. `\` (from systemd-escape) are
+/// matched literally.
+fn unit_dropin_glob(unit_path: &Path) -> Result<glob::Paths> {
+    let prefix = glob::Pattern::escape(&format!("{}.d", unit_path.display()));
+    glob(&format!("{prefix}/*.conf")).context("Invalid glob pattern")
+}
+
 // This function takes the path to a systemd configuration file (like a unit configuration) and
 // parses it into a UnitInfo structure.
 //
@@ -428,9 +436,7 @@ fn parse_unit(unit_file: &Path, base_unit_path: &Path) -> Result<UnitInfo> {
         )
     })?;
 
-    for entry in
-        glob(&format!("{}.d/*.conf", base_unit_path.display())).context("Invalid glob pattern")?
-    {
+    for entry in unit_dropin_glob(base_unit_path)? {
         let Ok(entry) = entry else {
             continue;
         };
@@ -442,9 +448,7 @@ fn parse_unit(unit_file: &Path, base_unit_path: &Path) -> Result<UnitInfo> {
 
     // Handle drop-in template-unit instance overrides
     if unit_file != base_unit_path {
-        for entry in
-            glob(&format!("{}.d/*.conf", unit_file.display())).context("Invalid glob pattern")?
-        {
+        for entry in unit_dropin_glob(unit_file)? {
             let Ok(entry) = entry else {
                 continue;
             };
@@ -1076,12 +1080,8 @@ fn collect_unit_changes(
 
                 // Handle instances defined as drop-ins
                 let mut current_dropins =
-                    glob(&format!("{}.d/*.conf", current_unit_file.display()))
-                        .context("Invalid glob pattern")?
-                        .filter_map(|v| v.ok());
-                let mut new_dropins = glob(&format!("{}.d/*.conf", new_unit_file.display()))
-                    .context("Invalid glob pattern")?
-                    .filter_map(|v| v.ok());
+                    unit_dropin_glob(&current_unit_file)?.filter_map(|v| v.ok());
+                let mut new_dropins = unit_dropin_glob(&new_unit_file)?.filter_map(|v| v.ok());
 
                 // When the unit is disabled, the override files will be a symlink to /dev/null instead.
                 dropins_removed =
