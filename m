From: "L-Trump" <ltrump@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] easytier: 2.7.0 -> 2.7.1
Date: Mon, 23 Nov 2026 10:42:57 +0000
Message-ID: <592068.patch.c6af2eac023e@nixpkgs.nixlore.dev>
In-Reply-To: <592068@nixpkgs.nixlore.dev>
References: <592068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592068/commits/c6af2eac023eeda21945f7eba9c27b78ab9ca7ea
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove patches from previous update
---
 ...stls-select-ring-provider-explicitly.patch | 23 -------------------
 pkgs/by-name/ea/easytier/package.nix          | 21 +++--------------
 2 files changed, 3 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/ea/easytier/0002-rustls-select-ring-provider-explicitly.patch

diff --git a/pkgs/by-name/ea/easytier/0002-rustls-select-ring-provider-explicitly.patch b/pkgs/by-name/ea/easytier/0002-rustls-select-ring-provider-explicitly.patch
deleted file mode 100644
index a68b27dba389..000000000000
--- a/pkgs/by-name/ea/easytier/0002-rustls-select-ring-provider-explicitly.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-# rustls has two backends enabled when easytier-web is built alongside the CLI;
-# upstream fix for that is EasyTier/EasyTier#2648 (issue #2607).
-
-diff --git a/easytier-core/src/connectivity/manual/discovery/implementation.rs b/easytier-core/src/connectivity/manual/discovery/implementation.rs
---- a/easytier-core/src/connectivity/manual/discovery/implementation.rs
-+++ b/easytier-core/src/connectivity/manual/discovery/implementation.rs
-@@ -187,9 +187,13 @@ where
-         let root_store = rustls::RootCertStore {
-             roots: webpki_roots::TLS_SERVER_ROOTS.to_vec(),
-         };
--        let tls_config = rustls::ClientConfig::builder()
--            .with_root_certificates(root_store)
--            .with_no_client_auth();
-+        let tls_config = rustls::ClientConfig::builder_with_provider(Arc::new(
-+            rustls::crypto::ring::default_provider(),
-+        ))
-+        .with_safe_default_protocol_versions()
-+        .context("selecting HTTPS protocol versions failed")?
-+        .with_root_certificates(root_store)
-+        .with_no_client_auth();
-         let stream = TlsConnector::from(Arc::new(tls_config))
-             .connect(server_name, socket)
-             .await
diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index 246b3af4a245..711fb79050fc 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   rustPlatform,
   protobuf,
   pkg-config,
@@ -22,30 +21,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "easytier";
-  version = "2.7.0";
+  version = "2.7.1";
 
   src = fetchFromGitHub {
     owner = "EasyTier";
     repo = "EasyTier";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t/a4V1pMoqr9fVfMGHJUfJPk8VD+mbOxB2Cvb2lsX9Q=";
+    hash = "sha256-dJzOUiun3Gg+lnMMmkEZkYRfwr5N0K2Y6r9aazVngWI=";
   };
 
-  cargoHash = "sha256-/dVCPkDGgvDEUnCb1EfH2Y0Yn48h4mYuUben0GNwvoo=";
-
-  patches = [
-    # TODO: remove after next release
-    # `dep:` in easytier-core drops the implicit `smoltcp` feature that
-    # cargo-auditable expects; see rust-secure-code/cargo-auditable#124.
-    (fetchpatch2 {
-      name = "expose-smoltcp-feature.patch";
-      url = "https://github.com/EasyTier/EasyTier/commit/3a0acccf46eff19c88d372a4b06749eccc9fa708.patch?full_index=1";
-      hash = "sha256-tV7TtBF8WPmVnVYp7KiaS8Ek48Y/6BmRSICF38Q2ESc=";
-    })
-    # Building easytier-web next to the CLI enables two rustls backends, which
-    # makes HTTPS peer discovery panic; backport of EasyTier/EasyTier#2648.
-    ./0002-rustls-select-ring-provider-explicitly.patch
-  ];
+  cargoHash = "sha256-1GRH5lZjYtdLKJh1Re2ym7F1JJDI9rILYD/djX6p9DY=";
 
   nativeBuildInputs = [
     protobuf
