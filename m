From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vaults: drop
Date: Sat, 11 Jul 2026 21:39:21 +0000
Message-ID: <540864.patch.f2adadc27808@nixpkgs.nixlore.dev>
In-Reply-To: <540864@nixpkgs.nixlore.dev>
References: <540864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540864/commits/f2adadc278083457677adda4c085815f5beca0b5
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vaults has been removed as it depends on FUSE 2 and CryFS.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/va/vaults/package.nix            |  89 -----------
 .../va/vaults/remove_flatpak_dependency.patch | 139 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 3 files changed, 1 insertion(+), 228 deletions(-)
 delete mode 100644 pkgs/by-name/va/vaults/package.nix
 delete mode 100644 pkgs/by-name/va/vaults/remove_flatpak_dependency.patch

diff --git a/pkgs/by-name/va/vaults/package.nix b/pkgs/by-name/va/vaults/package.nix
deleted file mode 100644
index 8a55f45bf772..000000000000
--- a/pkgs/by-name/va/vaults/package.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  replaceVars,
-  appstream-glib,
-  desktop-file-utils,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  rustPlatform,
-  rustc,
-  cargo,
-  wrapGAppsHook3,
-  glib,
-  gtk4,
-  libadwaita,
-  wayland,
-  gocryptfs,
-  cryfs,
-  fuse,
-  util-linux,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vaults";
-  version = "0.10.0";
-
-  src = fetchFromGitHub {
-    owner = "mpobaschnig";
-    repo = "vaults";
-    tag = finalAttrs.version;
-    hash = "sha256-B4CNEghMfP+r0poyhE102zC1Yd2U5ocV1MCMEVEMjEY=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-my4CxFIEN19juo/ya2vlkejQTaZsyoYLtFTR7iCT9s0=";
-  };
-
-  patches = [
-    (replaceVars ./remove_flatpak_dependency.patch {
-      cryfs = lib.getExe' cryfs "cryfs";
-      gocryptfs = lib.getExe' gocryptfs "gocryptfs";
-      fusermount = lib.getExe' fuse "fusermount";
-      umount = lib.getExe' util-linux "umount";
-    })
-  ];
-
-  postPatch = ''
-    patchShebangs build-aux
-  '';
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-    cargo
-    rustc
-    rustPlatform.cargoSetupHook
-  ];
-
-  buildInputs = [
-    appstream-glib
-    gtk4
-    python3
-    glib
-    libadwaita
-    wayland
-    gocryptfs
-    cryfs
-  ];
-
-  meta = {
-    description = "GTK frontend for encrypted vaults supporting gocryptfs and CryFS for encryption";
-    homepage = "https://mpobaschnig.github.io/vaults/";
-    changelog = "https://github.com/mpobaschnig/vaults/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      benneti
-      aleksana
-    ];
-    mainProgram = "vaults";
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/va/vaults/remove_flatpak_dependency.patch b/pkgs/by-name/va/vaults/remove_flatpak_dependency.patch
deleted file mode 100644
index 7f7e863494de..000000000000
--- a/pkgs/by-name/va/vaults/remove_flatpak_dependency.patch
+++ /dev/null
@@ -1,139 +0,0 @@
-diff --git a/src/backend/cryfs.rs b/src/backend/cryfs.rs
-index 089bf03..157c72a 100644
---- a/src/backend/cryfs.rs
-+++ b/src/backend/cryfs.rs
-@@ -35,13 +35,7 @@ fn get_binary_path(vault_config: &VaultConfig) -> String {
-         }
-     }
- 
--    let global_config = GlobalConfigManager::instance().get_flatpak_info();
--    let instance_path = global_config
--        .section(Some("Instance"))
--        .unwrap()
--        .get("app-path")
--        .unwrap();
--    let cryfs_instance_path = instance_path.to_owned() + "/bin/cryfs";
-+    let cryfs_instance_path = "@cryfs@".to_string();
-     log::info!("CryFS binary path: {}", cryfs_instance_path);
-     cryfs_instance_path
- }
-@@ -49,9 +43,7 @@ fn get_binary_path(vault_config: &VaultConfig) -> String {
- pub fn is_available(vault_config: &VaultConfig) -> Result<bool, BackendError> {
-     log::trace!("is_available({:?})", vault_config);
- 
--    let output = Command::new("flatpak-spawn")
--        .arg("--host")
--        .arg(get_binary_path(vault_config))
-+    let output = Command::new(get_binary_path(vault_config))
-         .arg("--version")
-         .output()?;
-     log::debug!("CryFS output: {:?}", output);
-@@ -64,9 +56,7 @@ pub fn is_available(vault_config: &VaultConfig) -> Result<bool, BackendError> {
- pub fn init(vault_config: &VaultConfig, password: String) -> Result<(), BackendError> {
-     log::trace!("init({:?}, password: <redacted>)", vault_config);
- 
--    let mut child = Command::new("flatpak-spawn")
--        .arg("--host")
--        .arg(get_binary_path(vault_config))
-+    let mut child = Command::new(get_binary_path(vault_config))
-         .env("CRYFS_FRONTEND", "noninteractive")
-         .stdin(Stdio::piped())
-         .stdout(Stdio::piped())
-@@ -106,9 +96,7 @@ pub fn init(vault_config: &VaultConfig, password: String) -> Result<(), BackendE
- pub fn open(vault_config: &VaultConfig, password: String) -> Result<(), BackendError> {
-     log::trace!("open({:?}, password: <redacted>)", vault_config);
- 
--    let mut child = Command::new("flatpak-spawn")
--        .arg("--host")
--        .arg(get_binary_path(vault_config))
-+    let mut child = Command::new(get_binary_path(vault_config))
-         .env("CRYFS_FRONTEND", "noninteractive")
-         .stdin(Stdio::piped())
-         .stdout(Stdio::piped())
-@@ -143,9 +131,7 @@ pub fn open(vault_config: &VaultConfig, password: String) -> Result<(), BackendE
- pub fn close(vault_config: &VaultConfig) -> Result<(), BackendError> {
-     log::trace!("close({:?})", vault_config);
- 
--    let child = Command::new("flatpak-spawn")
--        .arg("--host")
--        .arg("fusermount")
-+    let child = Command::new("@fusermount@")
-         .arg("-u")
-         .stdout(Stdio::piped())
-         .arg(&vault_config.mount_directory)
-diff --git a/src/backend/gocryptfs.rs b/src/backend/gocryptfs.rs
-index 9638f3a..ffa8f44 100644
---- a/src/backend/gocryptfs.rs
-+++ b/src/backend/gocryptfs.rs
-@@ -35,13 +35,7 @@ fn get_binary_path(vault_config: &VaultConfig) -> String {
-         }
-     }
- 
--    let global_config = GlobalConfigManager::instance().get_flatpak_info();
--    let instance_path = global_config
--        .section(Some("Instance"))
--        .unwrap()
--        .get("app-path")
--        .unwrap();
--    let gocryptfs_instance_path = instance_path.to_owned() + "/bin/gocryptfs";
-+    let gocryptfs_instance_path = "@gocryptfs@".to_string();
-     log::info!("gocryptfs binary path: {}", gocryptfs_instance_path);
-     gocryptfs_instance_path
- }
-@@ -49,9 +43,7 @@ fn get_binary_path(vault_config: &VaultConfig) -> String {
- pub fn is_available(vault_config: &VaultConfig) -> Result<bool, BackendError> {
-     log::trace!("is_available({:?})", vault_config);
- 
--    let output = Command::new("flatpak-spawn")
--        .arg("--host")
--        .arg(get_binary_path(vault_config))
-+    let output = Command::new(get_binary_path(vault_config))
-         .arg("--version")
-         .output()?;
-     log::debug!("gocryptfs output: {:?}", output);
-@@ -64,9 +56,7 @@ pub fn is_available(vault_config: &VaultConfig) -> Result<bool, BackendError> {
- pub fn init(vault_config: &VaultConfig, password: String) -> Result<(), BackendError> {
-     log::trace!("init({:?}, password: <redacted>)", vault_config);
- 
--    let mut child = Command::new("flatpak-spawn")
--        .arg("--host")
--        .arg(get_binary_path(vault_config))
-+    let mut child = Command::new(get_binary_path(vault_config))
-         .stdin(Stdio::piped())
-         .stdout(Stdio::piped())
-         .arg("--init")
-@@ -104,9 +94,7 @@ pub fn init(vault_config: &VaultConfig, password: String) -> Result<(), BackendE
- pub fn open(vault_config: &VaultConfig, password: String) -> Result<(), BackendError> {
-     log::trace!("open({:?}, password: <redacted>)", vault_config);
- 
--    let mut child = Command::new("flatpak-spawn")
--        .arg("--host")
--        .arg(get_binary_path(vault_config))
-+    let mut child = Command::new(get_binary_path(vault_config))
-         .stdin(Stdio::piped())
-         .stdout(Stdio::piped())
-         .arg("-q")
-@@ -142,9 +130,7 @@ pub fn open(vault_config: &VaultConfig, password: String) -> Result<(), BackendE
- pub fn close(vault_config: &VaultConfig) -> Result<(), BackendError> {
-     log::trace!("close({:?}, password: <redacted>)", vault_config);
- 
--    let child = Command::new("flatpak-spawn")
--        .arg("--host")
--        .arg("umount")
-+    let child = Command::new("@umount@")
-         .stdout(Stdio::piped())
-         .arg(&vault_config.mount_directory)
-         .spawn()?;
-diff --git a/src/global_config_manager.rs b/src/global_config_manager.rs
-index 619bb18..cea9ac3 100644
---- a/src/global_config_manager.rs
-+++ b/src/global_config_manager.rs
-@@ -102,7 +102,7 @@ impl GlobalConfigManager {
-         let object: Self = glib::Object::new();
- 
-         *object.imp().flatpak_info.borrow_mut() =
--            Ini::load_from_file("/.flatpak-info").expect("Could not load .flatpak-info");
-+            Ini::load_from_file("/.flatpak-info").unwrap_or_else(|_| Ini::new());
- 
-         match user_config_dir().as_os_str().to_str() {
-             Some(user_config_directory) => {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a5bb5b418569..dbbf5a708693 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2322,6 +2322,7 @@ mapAliases {
   varnish60Packages = throw "varnish 6.0 has been removed as it used unmaintained dependencies.  Please upgrade to 'varnish80' or 'vinyl-cache_9'."; # Added 2026-05-29
   varnish77 = throw "varnish 7.7 is EOL. Please upgrade to 'varnish80' or 'vinyl-cache_9'."; # Added 2026-05-01
   varnish77Packages = throw "varnish 7.7 is EOL. Please upgrade to 'varnish80' or 'vinyl-cache_9'."; # Added 2026-05-01
+  vaults = throw "'vaults' has been removed as it depends on 'fuse2', which is deprecated and no longer available in Nixpkgs."; # Added 2026-07-12
   vaultwarden-vault = throw "'vaultwarden-vault' has been renamed to/replaced by 'vaultwarden.webvault'"; # Converted to throw 2025-10-27
   vazir-fonts = throw "'vazir-fonts' has been renamed to 'vazirmatn'"; # Added 2026-06-15
   vbetool = throw "'vbetool' has been removed as it is broken and not maintained upstream."; # Added 2025-06-11
