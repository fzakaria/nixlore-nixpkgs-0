From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-nextest: update `no-dtrace-macos.patch`
Date: Mon, 09 Feb 2026 16:36:42 +0000
Message-ID: <488786.patch.0b6968488ed4@nixpkgs.nixlore.dev>
In-Reply-To: <488786@nixpkgs.nixlore.dev>
References: <488786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488786/commits/0b6968488ed418a431856784fd9c1667fb11d4bc
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Formatting changes broke this patch with `cargo-nextest-0.9.126`.

See: https://github.com/nextest-rs/nextest/pull/3027
See: https://github.com/NixOS/nixpkgs/pull/456256
See: https://github.com/NixOS/nixpkgs/pull/392918
---
 .../ca/cargo-nextest/no-dtrace-macos.patch    | 78 +++++++++----------
 1 file changed, 39 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-nextest/no-dtrace-macos.patch b/pkgs/by-name/ca/cargo-nextest/no-dtrace-macos.patch
index ffd49c79d4dc..f7142c2156d1 100644
--- a/pkgs/by-name/ca/cargo-nextest/no-dtrace-macos.patch
+++ b/pkgs/by-name/ca/cargo-nextest/no-dtrace-macos.patch
@@ -1,62 +1,62 @@
 diff --git a/nextest-runner/Cargo.toml b/nextest-runner/Cargo.toml
-index 776c9341..06196bd2 100644
+index 748f162e4c..2cda438ded 100644
 --- a/nextest-runner/Cargo.toml
 +++ b/nextest-runner/Cargo.toml
-@@ -118,7 +118,7 @@ nix.workspace = true
+@@ -126,7 +126,7 @@
  #
  # Also, usdt 0.6.0 fails to compile on x86_64-apple-darwin, so restrict it to
  # aarch64-apple-darwin.
 -[target.'cfg(any(all(target_arch = "x86_64", any(target_os = "linux", target_os = "freebsd", target_os = "illumos")), all(target_arch = "aarch64", any(target_os = "macos", target_os = "freebsd", target_os = "illumos"))))'.dependencies]
 +[target.'cfg(any(all(target_arch = "x86_64", any(target_os = "linux", target_os = "freebsd", target_os = "illumos")), all(target_arch = "aarch64", any(target_os = "freebsd", target_os = "illumos"))))'.dependencies]
- usdt = "0.6.0"
+ usdt = { version = "0.6.0", optional = true }
  
  [target.'cfg(windows)'.dependencies]
 diff --git a/nextest-runner/src/usdt.rs b/nextest-runner/src/usdt.rs
-index 7732eeb4..af69015b 100644
+index b0905030a4..a1abbcfdca 100644
 --- a/nextest-runner/src/usdt.rs
 +++ b/nextest-runner/src/usdt.rs
-@@ -28,7 +28,7 @@ use serde::Serialize;
-     ),
-     all(
-         target_arch = "aarch64",
--        any(target_os = "macos", target_os = "freebsd", target_os = "illumos")
-+        any(target_os = "freebsd", target_os = "illumos")
+@@ -30,7 +30,7 @@
+         ),
+         all(
+             target_arch = "aarch64",
+-            any(target_os = "macos", target_os = "freebsd", target_os = "illumos")
++            any(target_os = "freebsd", target_os = "illumos")
+         )
      )
  ))]
- pub fn register_probes() -> Result<(), usdt::Error> {
-@@ -43,7 +43,7 @@ pub fn register_probes() -> Result<(), usdt::Error> {
-     ),
-     all(
-         target_arch = "aarch64",
--        any(target_os = "macos", target_os = "freebsd", target_os = "illumos")
-+        any(target_os = "freebsd", target_os = "illumos")
+@@ -48,7 +48,7 @@
+         ),
+         all(
+             target_arch = "aarch64",
+-            any(target_os = "macos", target_os = "freebsd", target_os = "illumos")
++            any(target_os = "freebsd", target_os = "illumos")
+         )
      )
  )))]
- pub fn register_probes() -> Result<(), std::convert::Infallible> {
-@@ -57,7 +57,7 @@ pub fn register_probes() -> Result<(), std::convert::Infallible> {
-     ),
-     all(
-         target_arch = "aarch64",
--        any(target_os = "macos", target_os = "freebsd", target_os = "illumos")
-+        any(target_os = "freebsd", target_os = "illumos")
+@@ -65,7 +65,7 @@
+         ),
+         all(
+             target_arch = "aarch64",
+-            any(target_os = "macos", target_os = "freebsd", target_os = "illumos")
++            any(target_os = "freebsd", target_os = "illumos")
+         )
      )
  ))]
- #[usdt::provider(provider = "nextest")]
-@@ -135,7 +135,7 @@ pub mod usdt_probes {
-     ),
-     all(
-         target_arch = "aarch64",
--        any(target_os = "macos", target_os = "freebsd", target_os = "illumos")
-+        any(target_os = "freebsd", target_os = "illumos")
+@@ -146,7 +146,7 @@
+         ),
+         all(
+             target_arch = "aarch64",
+-            any(target_os = "macos", target_os = "freebsd", target_os = "illumos")
++            any(target_os = "freebsd", target_os = "illumos")
+         )
      )
  ))]
- #[macro_export]
-@@ -246,7 +246,7 @@ macro_rules! fire_usdt {
-     ),
-     all(
-         target_arch = "aarch64",
--        any(target_os = "macos", target_os = "freebsd", target_os = "illumos")
-+        any(target_os = "freebsd", target_os = "illumos")
+@@ -260,7 +260,7 @@
+         ),
+         all(
+             target_arch = "aarch64",
+-            any(target_os = "macos", target_os = "freebsd", target_os = "illumos")
++            any(target_os = "freebsd", target_os = "illumos")
+         )
      )
  )))]
- #[macro_export]
