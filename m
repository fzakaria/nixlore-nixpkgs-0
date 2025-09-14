From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] switch-to-configuration-ng: handle automounts in /etc/fstab
Date: Sun, 14 Sep 2025 21:07:57 +0000
Message-ID: <443001.patch.cd961a6683dc@nixpkgs.nixlore.dev>
In-Reply-To: <443001@nixpkgs.nixlore.dev>
References: <443001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443001/commits/cd961a6683dce1cc60af501c3f55188bc03e1e96
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nicer to use DBus APIs in order to obtain unit information
such as whether a unit is an automount unit, but in order to support the
"dry-activate" subcommand to switch-to-configuration, we must obtain
information without direct interaction with systemd and the DBus API it
exposes.
---
 .../sw/switch-to-configuration-ng/src/src/main.rs     | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index 183d2648d2b0..1472022d47d1 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -818,9 +818,12 @@ fn parse_fstab(fstab: impl BufRead) -> (HashMap<String, Filesystem>, HashMap<Str
 
 // Converts a path to the name of a systemd mount unit that would be responsible for mounting this
 // path.
-fn path_to_unit_name(bin_path: &Path, path: &str) -> String {
+fn path_to_unit_name(bin_path: &Path, path: &str, is_automount: bool) -> String {
     let Ok(output) = std::process::Command::new(bin_path.join("systemd-escape"))
-        .arg("--suffix=mount")
+        .arg(format!(
+            "--suffix={}",
+            if is_automount { "automount" } else { "mount" }
+        ))
         .arg("-p")
         .arg(path)
         .output()
@@ -1337,8 +1340,10 @@ won't take effect until you reboot the system.
         .unwrap_or_default();
 
     for (mountpoint, current_filesystem) in current_filesystems {
+        let is_automount = current_filesystem.options.contains("x-systemd.automount");
+
         // Use current version of systemctl binary before daemon is reexeced.
-        let unit = path_to_unit_name(&current_system_bin, &mountpoint);
+        let unit = path_to_unit_name(&current_system_bin, &mountpoint, is_automount);
         if let Some(new_filesystem) = new_filesystems.get(&mountpoint) {
             if current_filesystem.fs_type != new_filesystem.fs_type
                 || current_filesystem.device != new_filesystem.device
