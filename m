From: "Ran" <jackocsmic@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-verge-rev: 2.5.2 -> 2.5.8
Date: Mon, 02 Nov 2026 03:03:26 +0000
Message-ID: <582066.patch.6122eb8047f8@nixpkgs.nixlore.dev>
In-Reply-To: <582066@nixpkgs.nixlore.dev>
References: <582066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582066/commits/6122eb8047f8d77bda5d8c0d2515d8958f36ed4c
X-GitHub-Login: RanEigen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-verge-rev/package.nix   |  10 +-
 .../patch-service-directory.patch             | 106 ++++++++----------
 pkgs/by-name/cl/clash-verge-rev/service.nix   |   6 +-
 pkgs/by-name/cl/clash-verge-rev/unwrapped.nix |  12 +-
 .../cl/clash-verge-rev/update-webpki.patch    |  97 ++--------------
 5 files changed, 69 insertions(+), 162 deletions(-)

diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index 9878f4a1f8dc..5f7819692277 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -3,6 +3,7 @@
   mihomo,
   callPackage,
   fetchFromGitHub,
+  dbip-asn-lite,
   dbip-country-lite,
   stdenv,
   wrapGAppsHook3,
@@ -13,13 +14,13 @@
 let
   pname = "clash-verge-rev";
   # Please keep service version in sync
-  version = "2.5.2";
+  version = "2.5.8";
 
   src = fetchFromGitHub {
     owner = "clash-verge-rev";
     repo = "clash-verge-rev";
     tag = "v${version}";
-    hash = "sha256-5Txjuzq91D+FfBHaXenES4eprIdIKHUFMOKtrHSdbw4=";
+    hash = "sha256-fN57Vrl4Zo5LsPIAjgnoI6fvce1QHR4scZFtEDqdnyQ=";
   };
 
   cargoPatches = [
@@ -29,8 +30,8 @@ let
     ./update-webpki.patch
   ];
 
-  pnpm-hash = "sha256-AS07hD3QqPJDLLUvNgArtXpH54ek14PmEjevP1WxTHs=";
-  vendor-hash = "sha256-SrBrMcAJ9bboFytioXXSQmKYytyHo7qOl98NmsEn7VA=";
+  pnpm-hash = "sha256-OeYevmcOVRL8Resq/q/ZRFqsjXk6doibUnjBDj5dxnw=";
+  vendor-hash = "sha256-2eXwUrm0IPMNtKbL80ECpMU9oSfQdpA53AVkbndF0Yg=";
 
   service = callPackage ./service.nix {
     inherit
@@ -91,6 +92,7 @@ stdenv.mkDerivation {
     ln -s ${v2ray-geoip}/share/v2ray/geoip.dat $out/lib/Clash\ Verge/resources/geoip.dat
     ln -s ${v2ray-domain-list-community}/share/v2ray/geosite.dat $out/lib/Clash\ Verge/resources/geosite.dat
     ln -s ${dbip-country-lite.mmdb} $out/lib/Clash\ Verge/resources/Country.mmdb
+    ln -s ${dbip-asn-lite.mmdb} $out/lib/Clash\ Verge/resources/ASN.mmdb
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/cl/clash-verge-rev/patch-service-directory.patch b/pkgs/by-name/cl/clash-verge-rev/patch-service-directory.patch
index 8b9aa2962a23..833339ffdff4 100644
--- a/pkgs/by-name/cl/clash-verge-rev/patch-service-directory.patch
+++ b/pkgs/by-name/cl/clash-verge-rev/patch-service-directory.patch
@@ -1,65 +1,49 @@
-diff --git a/src/core/server.rs b/src/core/server.rs
-index 0098b20..db189e2 100644
---- a/src/core/server.rs
-+++ b/src/core/server.rs
-@@ -73,7 +73,7 @@ pub async fn run_ipc_server() -> Result<JoinHandle<Result<()>>> {
-                 tokio::time::sleep(std::time::Duration::from_millis(25)).await;
-             }
-             if socket_ready {
--                fs::set_permissions(paths.ipc_path(), Permissions::from_mode(0o777)).await?;
-+                fs::set_permissions(paths.ipc_path(), Permissions::from_mode(0o660)).await?;
-             } else {
-                 warn!(
-                     "IPC socket {:?} did not appear before permission update timeout",
-@@ -298,19 +298,9 @@ fn ensure_ipc_dir(dir: &std::path::Path) -> std::io::Result<()> {
-         return Err(std::io::Error::last_os_error());
-     }
-
--    let gid = resolve_ipc_dir_gid();
--    // 以 root 运行(生产/launchd)时强制属主为 root:若攻击者预置 `/tmp/verge` 为其拥有的
--    // 真实目录,必须夺回属主,否则其以 owner 身份保留对目录(及内部 socket)的管理权。
--    // 非 root(测试/开发)既无权设 root 属主也无攻击面,跳过 chown,仅设权限位。
--    // chown/chmod 失败即 fatal;`&&`/`||` 短路使 `last_os_error()` 为失败 syscall 的 errno。
--    let chown_ok =
--        unsafe { platform_lib::geteuid() } != 0 || unsafe { platform_lib::fchown(fd, 0, gid) } == 0;
--    let ok = chown_ok && unsafe { platform_lib::fchmod(fd, 0o2770 as platform_lib::mode_t) } == 0;
--    let result = if ok {
--        Ok(())
--    } else {
--        Err(std::io::Error::last_os_error())
--    };
-+    // The NixOS module's RuntimeDirectory owns the directory access policy.
-+    // Opening it with O_NOFOLLOW above still validates that it is not a symlink.
-+    let result: std::io::Result<()> = Ok(());
-     unsafe {
-         platform_lib::close(fd);
-     }
-@@ -414,14 +404,9 @@ pub fn spawn_socket_dir_watchdog() {
-                 continue;
-             }
-
--            // 目录已存在：组属可能过期(开机落 staff、之后控制台用户主组不同)，或被替换为
--            // symlink/文件。用 lstat(no-follow)判断，必要时经 ensure_ipc_dir 安全收敛
--            // (issue #7333 开机竞态尾部 + /tmp symlink 防护)。一致则跳过，避免抖动。
--            use std::os::unix::fs::MetadataExt;
--            let needs_fix = match std::fs::symlink_metadata(dir) {
--                Ok(meta) if meta.file_type().is_dir() => meta.gid() != resolve_ipc_dir_gid(),
--                _ => true,
--            };
-+            // RuntimeDirectory owns group and mode; only reject a replaced path.
-+            let needs_fix =
-+                !matches!(std::fs::symlink_metadata(dir), Ok(meta) if meta.file_type().is_dir());
-             if needs_fix && let Err(e) = ensure_ipc_dir(dir) {
-                 warn!("Failed to re-apply ownership on {:?}: {}", dir, e);
-             }
 diff --git a/src/lib.rs b/src/lib.rs
-index a21f89b..81175fc 100644
 --- a/src/lib.rs
 +++ b/src/lib.rs
-@@ -24,6 +24,6 @@ pub use client::*;
-
- #[cfg(all(unix, not(feature = "test")))]
--pub static IPC_PATH: &str = "/tmp/verge/clash-verge-service.sock";
+@@ -55,7 +55,7 @@ pub static IPC_PATH: &str = "/var/run/clash-verge-service-dev/service.sock";
+     not(feature = "test"),
+     not(feature = "development-channel")
+ ))]
+-pub static IPC_PATH: &str = "/run/clash-verge-service/service.sock";
 +pub static IPC_PATH: &str = "/run/clash-verge-rev/service.sock";
- #[cfg(all(windows, not(feature = "test")))]
- pub static IPC_PATH: &str = r"\\.\pipe\clash-verge-service";
+ #[cfg(all(
+     unix,
+     not(target_os = "macos"),
+diff --git a/src/core/server.rs b/src/core/server.rs
+--- a/src/core/server.rs
++++ b/src/core/server.rs
+@@ -462,3 +462,6 @@ fn ensure_control_runtime_dir(dir: &std::path::Path) -> std::io::Result<()> {
+-    crate::core::unix_security::ensure_service_directory(dir, 0o755)
+-        .map_err(|error| std::io::Error::other(error.to_string()))
++    let metadata = std::fs::symlink_metadata(dir)?;
++    if !metadata.file_type().is_dir() {
++        return Err(std::io::Error::other("runtime directory is not a real directory"));
++    }
++    Ok(())
+ }
+@@ -530,5 +533,5 @@ fn create_ipc_server() -> Result<IpcHttpServer> {
+-        use platform_lib::{S_IRGRP, S_IROTH, S_IRUSR, S_IWGRP, S_IWOTH, S_IWUSR, mode_t};
++        use platform_lib::{S_IRGRP, S_IRUSR, S_IWGRP, S_IWUSR, mode_t};
+-
++
+-        let mode: mode_t = platform_lib::mode_t::from(S_IRUSR | S_IWUSR | S_IRGRP | S_IWGRP | S_IROTH | S_IWOTH);
++        let mode: mode_t = platform_lib::mode_t::from(S_IRUSR | S_IWUSR | S_IRGRP | S_IWGRP);
+         let server = server.with_listener_mode(mode);
+         Ok(server)
+diff --git a/src/core/maintenance.rs b/src/core/maintenance.rs
+--- a/src/core/maintenance.rs
++++ b/src/core/maintenance.rs
+@@ -97,2 +97,5 @@ fn acquire_stopped_service_guard() -> Result<StoppedServiceGuard> {
+-        crate::core::unix_security::ensure_service_directory(paths.runtime_dir(), 0o755)?;
++        let metadata = std::fs::symlink_metadata(paths.runtime_dir())?;
++        if !metadata.file_type().is_dir() {
++            anyhow::bail!("service runtime directory is not a real directory");
++        }
+         let file = OpenOptions::new()
+diff --git a/tests/test_start_and_parse.rs b/tests/test_start_and_parse.rs
+--- a/tests/test_start_and_parse.rs
++++ b/tests/test_start_and_parse.rs
+@@ -38,1 +38,1 @@ async fn running_server_reports_its_protocol_and_status() -> Result<()> {
+-        assert_eq!(std::fs::metadata(socket)?.permissions().mode() & 0o777, 0o666);
++        assert_eq!(std::fs::metadata(socket)?.permissions().mode() & 0o777, 0o660);
diff --git a/pkgs/by-name/cl/clash-verge-rev/service.nix b/pkgs/by-name/cl/clash-verge-rev/service.nix
index bd9c3b776f67..ea60443159d3 100644
--- a/pkgs/by-name/cl/clash-verge-rev/service.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/service.nix
@@ -7,13 +7,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clash-verge-service-ipc";
-  version = "2.3.3";
+  version = "2.7.6";
 
   src = fetchFromGitHub {
     owner = "clash-verge-rev";
     repo = "clash-verge-service-ipc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/kr0C+4bhal7DqKudtZvhPYUyn6xbxQw57g6ieJV64w=";
+    hash = "sha256-4YFRonC0nYuh16djiXuZszSoH06x49RVrtLcBnsI7VI=";
   };
 
   patches = [
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./patch-service-directory.patch
   ];
 
-  cargoHash = "sha256-2/lFfhP2414iiH+zG2TvNy6uaCzDldoo7sIfhKrQaFg=";
+  cargoHash = "sha256-Lx/Pj4Aev4aR0KQg/cdOXt+gx+s2XAgPG+mr+6w9dnY=";
 
   buildFeatures = [
     "standalone"
diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
index 2d95bb672b77..b3bd9a8ffdb2 100644
--- a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
@@ -53,17 +53,17 @@ rustPlatform.buildRustPackage {
   };
 
   postPatch = ''
+    # This upstream patch is marked unused in Cargo.lock and is macOS-only.
+    # Cargo still tries to fetch it in offline Linux builds, so drop it here.
+    sed -i '/^tray-icon = { git = "https:\/\/github.com\/Tunglies\/tray-icon.git"/d' Cargo.toml
+
     # We disable the option to try to use the bleeding-edge version of mihomo
     # If you need a newer version, you can override the mihomo input of the wrapped package
     sed -i -e '/Mihomo Alpha/d' ./src/components/setting/mods/clash-core-viewer.tsx
 
-    # Set service.sock path
+    # Set the service IPC path to the NixOS module's RuntimeDirectory.
     substituteInPlace $cargoDepsCopy/*/clash_verge_service_ipc-*/src/lib.rs \
-      --replace-fail "/tmp/verge/clash-verge-service.sock" "/run/clash-verge-rev/service.sock"
-    # Set verge-mihomo.sock path
-    substituteInPlace src-tauri/src/utils/dirs.rs \
-      --replace-fail 'once("/tmp")' 'once(&std::env::var("XDG_RUNTIME_DIR").unwrap_or_else(|_| std::env::var("UID").map(|uid| format!("/run/user/{}", uid)).unwrap_or_else(|_| "/tmp".to_string())))' \
-      --replace-fail 'join("verge")' 'join("clash-verge-rev")'
+      --replace-fail "/run/clash-verge-service/service.sock" "/run/clash-verge-rev/service.sock"
 
     substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
       --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
diff --git a/pkgs/by-name/cl/clash-verge-rev/update-webpki.patch b/pkgs/by-name/cl/clash-verge-rev/update-webpki.patch
index 6b003fbb3673..8a8ac270b6ab 100644
--- a/pkgs/by-name/cl/clash-verge-rev/update-webpki.patch
+++ b/pkgs/by-name/cl/clash-verge-rev/update-webpki.patch
@@ -1,103 +1,24 @@
 diff --git a/Cargo.lock b/Cargo.lock
-index 4b817ca..5d73d46 100644
 --- a/Cargo.lock
 +++ b/Cargo.lock
-@@ -382,9 +382,9 @@ checksum = "f2032f911046de80f0a198e0901378627c33f59ea0ac00e363d481118bd70a53"
- 
- [[package]]
- name = "aws-lc-rs"
--version = "1.17.1"
-+version = "1.18.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "4342d8937fc7e5dd9b1c60292261c0670c882a2cd1719cfc11b1af41731e32ad"
-+checksum = "faac5829c2b74c28f830747e7818ccfb684261b5f48a1118b1e2a13d36dfab13"
- dependencies = [
-  "aws-lc-sys",
-  "zeroize",
-@@ -392,9 +392,9 @@ dependencies = [
- 
- [[package]]
- name = "aws-lc-sys"
--version = "0.42.0"
-+version = "0.46.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "6d9ceb1da931507a12f4fccea479dccd00da1943e1b4ae72d8e502d707361444"
-+checksum = "f1622d8446a2d4b2ce0c7eefc73dd43a99779028d5ee5c2dd8073a658ba8a2bc"
- dependencies = [
-  "cc",
-  "cmake",
-@@ -2259,7 +2259,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "39cab71617ae0d63f51a36d69f866391735b51691dbda63cf6f96d042b63efeb"
- dependencies = [
-  "libc",
-- "windows-sys 0.52.0",
-+ "windows-sys 0.59.0",
- ]
- 
- [[package]]
-@@ -5987,7 +5987,7 @@ dependencies = [
-  "errno",
-  "libc",
-  "linux-raw-sys 0.12.1",
-- "windows-sys 0.52.0",
-+ "windows-sys 0.59.0",
- ]
- 
- [[package]]
-@@ -6046,7 +6046,7 @@ dependencies = [
-  "security-framework",
-  "security-framework-sys",
-  "webpki-root-certs",
-- "windows-sys 0.52.0",
-+ "windows-sys 0.59.0",
- ]
- 
- [[package]]
-@@ -6057,9 +6057,9 @@ checksum = "f87165f0995f63a9fbeea62b64d10b4d9d8e78ec6d7d51fb2125fda7bb36788f"
- 
- [[package]]
+@@ -6124,4 +6124,4 @@
  name = "rustls-webpki"
--version = "0.103.13"
+-version = "0.103.15"
 +version = "0.103.16"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "61c429a8649f110dddef65e2a5ad240f747e85f7758a6bccc7e5777bd33f756e"
+-checksum = "f3c3cf1d8b1e7d4927e2d154c3fcb02979afb9939629c62cd9048d4f07b60ac2"
 +checksum = "4443b1b6d39d7c663139942cc4558262562d2c84123bb6282ef177009ca8b281"
- dependencies = [
-  "aws-lc-rs",
-  "ring",
-@@ -7551,10 +7551,10 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "32497e9a4c7b38532efcdebeef879707aa9f794296a4f0244f6f69e9bc8574bd"
- dependencies = [
-  "fastrand",
-- "getrandom 0.3.4",
-+ "getrandom 0.4.3",
-  "once_cell",
-  "rustix 1.1.4",
-- "windows-sys 0.52.0",
-+ "windows-sys 0.59.0",
- ]
- 
- [[package]]
-@@ -8852,18 +8852,18 @@ dependencies = [
- 
- [[package]]
+@@ -8986,4 +8986,4 @@
  name = "webpki-root-certs"
--version = "1.0.8"
+-version = "1.0.9"
 +version = "1.0.10"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "0d46a5a140e6f7afeccd8eae97eff335163939eac8b929834875168b29b3d267"
+-checksum = "b96554aa2acc8ccdb7e1c9a58a7a68dd5d13bccc69cd124cb09406db612a1c9b"
 +checksum = "58ec80e73fd8baf57bf0d9615554c75348bda990d6d5bbeab964dd068319fecb"
- dependencies = [
-  "rustls-pki-types",
- ]
- 
- [[package]]
+@@ -8995,4 +8995,4 @@
  name = "webpki-roots"
--version = "1.0.8"
+-version = "1.0.9"
 +version = "1.0.10"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "bf85cb06032201fa7c6f829d7db5a7e5aa45bcc0655327713065f6f0576731bf"
+-checksum = "7dcd9d09a39985f5344844e66b0c530a33843579125f23e21e9f0f220850f22a"
 +checksum = "1c1c8e20c8a38fc7d65abfe74eb7280e4aa667e8eec8bc84996d2874810748d9"
- dependencies = [
-  "rustls-pki-types",
- ]
