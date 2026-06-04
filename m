From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos-init: fall back to nixos-init.json when boot.json is absent
Date: Thu, 04 Jun 2026 11:17:15 +0000
Message-ID: <527922.patch.c93a163f9d05@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/c93a163f9d05bb084747e61679255f3aa7ee600a
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260604111715.EyxTMclSv_7kSqcpr36HArGgKOD7cgNQd6V5Z0AbDlA@z>

Containers and systems with `boot.bootspec.enable = false` do not get
a boot.json in their toplevel, so nixos-init could not load its config
in those cases.
For such configs, write the same config to a standalone nixos-init.json
file and have Config::from_toplevel try boot.json first, then nixos-init.json.
---
 .../modules/system/activation/nixos-init.nix  | 52 +++++++++++--------
 pkgs/by-name/ni/nixos-init/src/config.rs      | 52 +++++++++++++------
 2 files changed, 68 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/system/activation/nixos-init.nix b/nixos/modules/system/activation/nixos-init.nix
index be49b0135f4a..c7004aa6afda 100644
--- a/nixos/modules/system/activation/nixos-init.nix
+++ b/nixos/modules/system/activation/nixos-init.nix
@@ -7,6 +7,32 @@
 
 let
   cfg = config.system.nixos-init;
+
+  nixosInitConfig = {
+    nix_store_mount_opts = config.boot.nixStoreMountOpts;
+  }
+  // lib.optionalAttrs config.boot.kernel.enable {
+    firmware = "${config.hardware.firmware}/lib/firmware";
+  }
+  // lib.optionalAttrs config.boot.modprobeConfig.enable {
+    modprobe_binary = "${pkgs.kmod}/bin/modprobe";
+  }
+  // lib.optionalAttrs config.environment.createBinSh {
+    sh_binary = toString config.environment.binsh;
+  }
+  // lib.optionalAttrs config.environment.createUsrBinEnv {
+    env_binary = toString config.environment.usrbinenv;
+  }
+  // lib.optionalAttrs config.system.etc.overlay.enable {
+    etc_metadata_image = config.system.build.etcMetadataImage;
+    etc_basedir = config.system.build.etcBasedir;
+  };
+
+  # boot.json is not written for containers, so provide the same config
+  # in a standalone file in that case.
+  needsFallbackConfig = config.boot.isContainer;
+
+  nixosInitConfigFile = pkgs.writeText "nixos-init.json" (builtins.toJSON nixosInitConfig);
 in
 {
   options.system.nixos-init = {
@@ -22,27 +48,11 @@ in
 
   config = lib.mkMerge [
     {
-      boot.bootspec.extensions = {
-        "org.nixos.nixos-init.v1" = {
-          nix_store_mount_opts = config.boot.nixStoreMountOpts;
-        }
-        // lib.optionalAttrs config.boot.kernel.enable {
-          firmware = "${config.hardware.firmware}/lib/firmware";
-        }
-        // lib.optionalAttrs config.boot.modprobeConfig.enable {
-          modprobe_binary = "${pkgs.kmod}/bin/modprobe";
-        }
-        // lib.optionalAttrs config.environment.createBinSh {
-          sh_binary = toString config.environment.binsh;
-        }
-        // lib.optionalAttrs config.environment.createUsrBinEnv {
-          env_binary = toString config.environment.usrbinenv;
-        }
-        // lib.optionalAttrs config.system.etc.overlay.enable {
-          etc_metadata_image = config.system.build.etcMetadataImage;
-          etc_basedir = config.system.build.etcBasedir;
-        };
-      };
+      boot.bootspec.extensions."org.nixos.nixos-init.v1" = nixosInitConfig;
+
+      system.systemBuilderCommands = lib.optionalString needsFallbackConfig ''
+        ln -s ${nixosInitConfigFile} $out/nixos-init.json
+      '';
     }
     (lib.mkIf cfg.enable {
       assertions = [
diff --git a/pkgs/by-name/ni/nixos-init/src/config.rs b/pkgs/by-name/ni/nixos-init/src/config.rs
index eb93ff34ed86..802fc6451cb1 100644
--- a/pkgs/by-name/ni/nixos-init/src/config.rs
+++ b/pkgs/by-name/ni/nixos-init/src/config.rs
@@ -2,9 +2,11 @@ use serde::Deserialize;
 use std::fs;
 use std::path::{Path, PathBuf};
 
-use anyhow::{Context, Result};
+use anyhow::{Context, Result, bail};
 use bootspec::BootJson;
 
+const EXTENSION_KEY: &str = "org.nixos.nixos-init.v1";
+
 #[derive(Deserialize)]
 pub struct Config {
     pub firmware: Option<String>,
@@ -17,23 +19,43 @@ pub struct Config {
 }
 
 impl Config {
-    /// Read the config from the metadata file in the toplevel directory.
+    /// Read the config from the toplevel directory.
+    ///
+    /// Tries the bootspec extension in `boot.json` first, falling back to
+    /// `nixos-init.json` for systems where `boot.json` is not written
+    /// (containers).
     pub fn from_toplevel(toplevel: impl AsRef<Path>, prefix: &str) -> Result<Self> {
-        let bootspec_path =
-            PathBuf::from(prefix).join(toplevel.as_ref().join("boot.json").strip_prefix("/")?);
+        let toplevel_in_prefix =
+            PathBuf::from(prefix).join(toplevel.as_ref().strip_prefix("/").with_context(|| {
+                format!("toplevel {} is not absolute", toplevel.as_ref().display())
+            })?);
 
-        let boot_json: BootJson = fs::read(bootspec_path)
-            .context("Failed to read bootspec file")
-            .and_then(|raw| serde_json::from_slice(&raw).context("Failed to read bootspec JSON"))?;
+        let bootspec_path = toplevel_in_prefix.join("boot.json");
+        if bootspec_path.exists() {
+            let boot_json: BootJson = fs::read(&bootspec_path)
+                .with_context(|| format!("Failed to read {}", bootspec_path.display()))
+                .and_then(|b| serde_json::from_slice(&b).context("Failed to parse boot.json"))?;
+            let extension = boot_json
+                .extensions
+                .get(EXTENSION_KEY)
+                .with_context(|| format!("boot.json has no {EXTENSION_KEY} extension"))?;
+            return serde_json::from_value(extension.clone())
+                .with_context(|| format!("Failed to deserialize {EXTENSION_KEY} extension"));
+        }
 
-        let config = boot_json
-            .extensions
-            .get("org.nixos.nixos-init.v1")
-            .context("Failed to extract nixos-init bootspec extension")
-            .and_then(|v| {
-                serde_json::from_value(v.clone()).context("Failed to deserialise config")
-            })?;
+        let fallback_path = toplevel_in_prefix.join("nixos-init.json");
+        if fallback_path.exists() {
+            return fs::read(&fallback_path)
+                .with_context(|| format!("Failed to read {}", fallback_path.display()))
+                .and_then(|b| {
+                    serde_json::from_slice(&b).context("Failed to parse nixos-init.json")
+                });
+        }
 
-        Ok(config)
+        bail!(
+            "Neither {} nor {} found in toplevel",
+            bootspec_path.display(),
+            fallback_path.display()
+        )
     }
 }
