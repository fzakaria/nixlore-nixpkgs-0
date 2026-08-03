From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trusttunnel-endpoint: fix compatibility with newer boringssl
Date: Mon, 03 Aug 2026 10:11:11 +0000
Message-ID: <548746.patch.f68f32a21248@nixpkgs.nixlore.dev>
In-Reply-To: <548746@nixpkgs.nixlore.dev>
References: <548746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548746/commits/f68f32a21248732ec25bf496295b7a02227a0a95
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trusttunnel-endpoint currently depends on the boring crate on version 4,
which is pinned to a three years old version of boringssl.
As they do not make use of any deprecated features we only have to fix
one missing symbol, and can hopefully remove the patch once the PR
bringing quiche to boring v5 has been merged.

Co-Authored-By: K900 <me@0upti.me>
---
 .../boring-no-secp224r1.patch                 | 47 +++++++++++++++++++
 .../tr/trusttunnel-endpoint/package.nix       |  3 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/tr/trusttunnel-endpoint/boring-no-secp224r1.patch

diff --git a/pkgs/by-name/tr/trusttunnel-endpoint/boring-no-secp224r1.patch b/pkgs/by-name/tr/trusttunnel-endpoint/boring-no-secp224r1.patch
new file mode 100644
index 000000000000..96f0886f8930
--- /dev/null
+++ b/pkgs/by-name/tr/trusttunnel-endpoint/boring-no-secp224r1.patch
@@ -0,0 +1,47 @@
+--- a/src/nid.rs
++++ b/src/nid.rs
+@@ -173,7 +173,6 @@ impl Nid {
+     pub const SECP160R2: Nid = Nid(ffi::NID_secp160r2);
+     pub const SECP192K1: Nid = Nid(ffi::NID_secp192k1);
+     pub const SECP224K1: Nid = Nid(ffi::NID_secp224k1);
+-    pub const SECP224R1: Nid = Nid(ffi::NID_secp224r1);
+     pub const SECP256K1: Nid = Nid(ffi::NID_secp256k1);
+     pub const SECP384R1: Nid = Nid(ffi::NID_secp384r1);
+     pub const SECP521R1: Nid = Nid(ffi::NID_secp521r1);
+--- a/src/ssl/mod.rs
++++ b/src/ssl/mod.rs
+@@ -708,8 +708,6 @@ pub struct SslCurveNid(c_int);
+ pub struct SslCurve(c_int);
+
+ impl SslCurve {
+-    pub const SECP224R1: SslCurve = SslCurve(ffi::SSL_CURVE_SECP224R1 as _);
+-
+     pub const SECP256R1: SslCurve = SslCurve(ffi::SSL_CURVE_SECP256R1 as _);
+
+     pub const SECP384R1: SslCurve = SslCurve(ffi::SSL_CURVE_SECP384R1 as _);
+@@ -774,7 +772,6 @@ impl SslCurve {
+     #[allow(dead_code)]
+     pub fn nid(&self) -> Option<SslCurveNid> {
+         match self.0 {
+-            ffi::SSL_CURVE_SECP224R1 => Some(ffi::NID_secp224r1),
+             ffi::SSL_CURVE_SECP256R1 => Some(ffi::NID_X9_62_prime256v1),
+             ffi::SSL_CURVE_SECP384R1 => Some(ffi::NID_secp384r1),
+             ffi::SSL_CURVE_SECP521R1 => Some(ffi::NID_secp521r1),
+--- a/src/ssl/test/mod.rs
++++ b/src/ssl/test/mod.rs
+@@ -989,7 +989,6 @@ fn get_curve() {
+
+ #[test]
+ fn get_curve_name() {
+-    assert_eq!(SslCurve::SECP224R1.name(), Some("P-224"));
+     assert_eq!(SslCurve::SECP256R1.name(), Some("P-256"));
+     assert_eq!(SslCurve::SECP384R1.name(), Some("P-384"));
+     assert_eq!(SslCurve::SECP521R1.name(), Some("P-521"));
+@@ -1001,7 +1000,6 @@ fn get_curve_name() {
+ fn set_curves() {
+     let mut ctx = SslContext::builder(SslMethod::tls()).unwrap();
+     ctx.set_curves(&[
+-        SslCurve::SECP224R1,
+         SslCurve::SECP256R1,
+         SslCurve::SECP384R1,
+         SslCurve::X25519,
diff --git a/pkgs/by-name/tr/trusttunnel-endpoint/package.nix b/pkgs/by-name/tr/trusttunnel-endpoint/package.nix
index be5c3aee93c3..49d321b02640 100644
--- a/pkgs/by-name/tr/trusttunnel-endpoint/package.nix
+++ b/pkgs/by-name/tr/trusttunnel-endpoint/package.nix
@@ -26,6 +26,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace $cargoDepsCopy/*/boring-sys-*/build/main.rs $cargoDepsCopy/*/quiche-*/src/build.rs \
       --replace-fail "cargo:rustc-link-lib=static=crypto" "cargo:rustc-link-lib=dylib=crypto" \
       --replace-fail "cargo:rustc-link-lib=static=ssl" "cargo:rustc-link-lib=dylib=ssl"
+
+    # remove reference to deprecated boringssl API
+    patch -d $cargoDepsCopy/*/boring-4.19.0/ -p1 -i ${./boring-no-secp224r1.patch}
   '';
 
   env = {
