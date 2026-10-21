From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] easytier: fix outdated patch
Date: Wed, 21 Oct 2026 18:27:29 +0000
Message-ID: <576942.patch.87aa3ddae1a0@nixpkgs.nixlore.dev>
In-Reply-To: <576942@nixpkgs.nixlore.dev>
References: <576942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576942/commits/87aa3ddae1a097d4a15ac37e6d87ba40e0816548
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0002-rustls-select-ring-provider-explicitly.patch        | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/easytier/0002-rustls-select-ring-provider-explicitly.patch b/pkgs/by-name/ea/easytier/0002-rustls-select-ring-provider-explicitly.patch
index a68b27dba389..b02f076d224f 100644
--- a/pkgs/by-name/ea/easytier/0002-rustls-select-ring-provider-explicitly.patch
+++ b/pkgs/by-name/ea/easytier/0002-rustls-select-ring-provider-explicitly.patch
@@ -4,13 +4,16 @@
 diff --git a/easytier-core/src/connectivity/manual/discovery/implementation.rs b/easytier-core/src/connectivity/manual/discovery/implementation.rs
 --- a/easytier-core/src/connectivity/manual/discovery/implementation.rs
 +++ b/easytier-core/src/connectivity/manual/discovery/implementation.rs
-@@ -187,9 +187,13 @@ where
+@@ -187,9 +187,16 @@ where
          let root_store = rustls::RootCertStore {
              roots: webpki_roots::TLS_SERVER_ROOTS.to_vec(),
          };
 -        let tls_config = rustls::ClientConfig::builder()
 -            .with_root_certificates(root_store)
 -            .with_no_client_auth();
++        // A host application can enable another rustls backend through Cargo
++        // feature unification. Select ring explicitly instead of requiring a
++        // process-wide provider to have been initialized first (#2607).
 +        let tls_config = rustls::ClientConfig::builder_with_provider(Arc::new(
 +            rustls::crypto::ring::default_provider(),
 +        ))
