From: "L-Trump" <ltrump@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] easytier: backport rustls crypto provider selection
Date: Sun, 18 Oct 2026 06:20:08 +0000
Message-ID: <575504.patch.ffa068ad2450@nixpkgs.nixlore.dev>
In-Reply-To: <575504@nixpkgs.nixlore.dev>
References: <575504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575504/commits/ffa068ad24508a0fbbd4fc126b8285da8f74cb48
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of https://github.com/EasyTier/EasyTier/pull/2648.
---
 ...stls-select-ring-provider-explicitly.patch | 23 +++++++++++++++++++
 pkgs/by-name/ea/easytier/package.nix          |  3 +++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ea/easytier/0002-rustls-select-ring-provider-explicitly.patch

diff --git a/pkgs/by-name/ea/easytier/0002-rustls-select-ring-provider-explicitly.patch b/pkgs/by-name/ea/easytier/0002-rustls-select-ring-provider-explicitly.patch
new file mode 100644
index 000000000000..a68b27dba389
--- /dev/null
+++ b/pkgs/by-name/ea/easytier/0002-rustls-select-ring-provider-explicitly.patch
@@ -0,0 +1,23 @@
+# rustls has two backends enabled when easytier-web is built alongside the CLI;
+# upstream fix for that is EasyTier/EasyTier#2648 (issue #2607).
+
+diff --git a/easytier-core/src/connectivity/manual/discovery/implementation.rs b/easytier-core/src/connectivity/manual/discovery/implementation.rs
+--- a/easytier-core/src/connectivity/manual/discovery/implementation.rs
++++ b/easytier-core/src/connectivity/manual/discovery/implementation.rs
+@@ -187,9 +187,13 @@ where
+         let root_store = rustls::RootCertStore {
+             roots: webpki_roots::TLS_SERVER_ROOTS.to_vec(),
+         };
+-        let tls_config = rustls::ClientConfig::builder()
+-            .with_root_certificates(root_store)
+-            .with_no_client_auth();
++        let tls_config = rustls::ClientConfig::builder_with_provider(Arc::new(
++            rustls::crypto::ring::default_provider(),
++        ))
++        .with_safe_default_protocol_versions()
++        .context("selecting HTTPS protocol versions failed")?
++        .with_root_certificates(root_store)
++        .with_no_client_auth();
+         let stream = TlsConnector::from(Arc::new(tls_config))
+             .connect(server_name, socket)
+             .await
diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index 112901f84368..1f5d67f164df 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -38,6 +38,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       url = "https://github.com/EasyTier/EasyTier/commit/3a0acccf46eff19c88d372a4b06749eccc9fa708.patch?full_index=1";
       hash = "sha256-tV7TtBF8WPmVnVYp7KiaS8Ek48Y/6BmRSICF38Q2ESc=";
     })
+    # Building easytier-web next to the CLI enables two rustls backends, which
+    # makes HTTPS peer discovery panic; backport of EasyTier/EasyTier#2648.
+    ./0002-rustls-select-ring-provider-explicitly.patch
   ];
 
   nativeBuildInputs = [
