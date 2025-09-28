From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-init: handle kernels without module support
Date: Sun, 28 Sep 2025 21:06:11 +0000
Message-ID: <447005.patch.e29ad16baa0e@nixpkgs.nixlore.dev>
In-Reply-To: <447005@nixpkgs.nixlore.dev>
References: <447005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447005/commits/e29ad16baa0efa93efada14e65c0607f46d85419
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checks if MODPROBE_PATH exists and only then tries to write to it.
Otherwise it fails and logs that MODPROBE_PATH doesn't exist.

This enables using kernels that do not support loading modules.
---
 pkgs/by-name/ni/nixos-init/src/activate.rs | 25 ++++++++++++++--------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
index c8fe22447899..048b037d9a51 100644
--- a/pkgs/by-name/ni/nixos-init/src/activate.rs
+++ b/pkgs/by-name/ni/nixos-init/src/activate.rs
@@ -42,16 +42,21 @@ fn setup_modprobe(modprobe_binary: impl AsRef<Path>) -> Result<()> {
     // a procfs in a chroot would.
     const MODPROBE_PATH: &str = "/proc/sys/kernel/modprobe";
 
-    fs::write(
-        MODPROBE_PATH,
-        modprobe_binary.as_ref().as_os_str().as_encoded_bytes(),
-    )
-    .with_context(|| {
-        format!(
-            "Failed to populate modprobe path with {}",
-            modprobe_binary.as_ref().display()
+    if Path::new(MODPROBE_PATH).exists() {
+        fs::write(
+            MODPROBE_PATH,
+            modprobe_binary.as_ref().as_os_str().as_encoded_bytes(),
         )
-    })?;
+        .with_context(|| {
+            format!(
+                "Failed to populate modprobe path with {}",
+                modprobe_binary.as_ref().display()
+            )
+        })?;
+    } else {
+        log::info!("{MODPROBE_PATH} doesn't exist. Not populating it...");
+    }
+
     Ok(())
 }
 
@@ -74,6 +79,8 @@ fn setup_firmware_search_path(firmware: impl AsRef<Path>) -> Result<()> {
                 firmware.as_ref().display()
             )
         })?;
+    } else {
+        log::info!("{FIRMWARE_SERCH_PATH} doesn't exist. Not populating it...");
     }
 
     Ok(())
