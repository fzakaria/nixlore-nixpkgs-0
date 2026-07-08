From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-verge-rev: stop adding `x-scheme-handler/clash{,-verge}=clash-verge.desktop` to `~/.config/mimeapps.list` while launching
Date: Wed, 08 Jul 2026 14:51:09 +0000
Message-ID: <539637.patch.afd285057762@nixpkgs.nixlore.dev>
In-Reply-To: <539637@nixpkgs.nixlore.dev>
References: <539637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539637/commits/afd28505776294e4517ea315c53528445210a119
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that cause home-manager option `xdg.mimeApps` being clobbered

Upstream introduced this in https://github.com/clash-verge-rev/clash-verge-rev/pull/5154
---
 .../manual/release-notes/rl-2705.section.md   |  2 ++
 .../prevent-writing-mimeapps.patch            | 29 +++++++++++++++++++
 pkgs/by-name/cl/clash-verge-rev/unwrapped.nix |  3 +-
 3 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/cl/clash-verge-rev/prevent-writing-mimeapps.patch

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index da0144922374..132bc4a86d6d 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -21,6 +21,8 @@
   - Values other than booleans, ints, strings, paths or packages will be rejected.
   - `null` values now unset the value instead of producing an empty string.
 
+- The package `clash-verge-rev` now no longer adding `x-scheme-handler/clash{,-verge}=clash-verge.desktop` to `~/.config/mimeapps.list` while launching. You may use home-manager option `xdg.mimeApps` to restore them.
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/cl/clash-verge-rev/prevent-writing-mimeapps.patch b/pkgs/by-name/cl/clash-verge-rev/prevent-writing-mimeapps.patch
new file mode 100644
index 000000000000..14e496c4d82e
--- /dev/null
+++ b/pkgs/by-name/cl/clash-verge-rev/prevent-writing-mimeapps.patch
@@ -0,0 +1,29 @@
+diff --git a/src-tauri/src/utils/init.rs b/src-tauri/src/utils/init.rs
+index 2fffed66..a885d953 100644
+--- a/src-tauri/src/utils/init.rs
++++ b/src-tauri/src/utils/init.rs
+@@ -536,24 +536,6 @@ pub fn init_scheme() -> Result<()> {
+ }
+ #[cfg(target_os = "linux")]
+ pub fn init_scheme() -> Result<()> {
+-    const DESKTOP_FILE: &str = "clash-verge.desktop";
+-
+-    for scheme in DEEP_LINK_SCHEMES {
+-        let handler = format!("x-scheme-handler/{scheme}");
+-        let output = std::process::Command::new("xdg-mime")
+-            .arg("default")
+-            .arg(DESKTOP_FILE)
+-            .arg(&handler)
+-            .output()?;
+-        if !output.status.success() {
+-            return Err(anyhow::anyhow!(
+-                "failed to set {handler}, {}",
+-                String::from_utf8_lossy(&output.stderr)
+-            ));
+-        }
+-    }
+-
+-    crate::utils::linux::mime::ensure_mimeapps_entries(DESKTOP_FILE, DEEP_LINK_SCHEMES)?;
+     Ok(())
+ }
+ #[cfg(target_os = "macos")]
diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
index 6959e7394111..36b0ac03b7a2 100644
--- a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
@@ -22,7 +22,6 @@
   glib,
   kdePackages,
   libayatana-appindicator,
-  libsForQt5,
   libsoup_3,
   openssl,
   webkitgtk_4_1,
@@ -53,6 +52,8 @@ rustPlatform.buildRustPackage {
     OPENSSL_NO_VENDOR = 1;
   };
 
+  patches = [ ./prevent-writing-mimeapps.patch ];
+
   postPatch = ''
     # We disable the option to try to use the bleeding-edge version of mihomo
     # If you need a newer version, you can override the mihomo input of the wrapped package
