From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn-zpm: use system aws-lc and jemalloc
Date: Sat, 31 Oct 2026 17:32:47 +0000
Message-ID: <581476.patch.45dba900f7e5@nixpkgs.nixlore.dev>
In-Reply-To: <581476@nixpkgs.nixlore.dev>
References: <581476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581476/commits/45dba900f7e528696a9201efe687ba9ee0686c6d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, incl. aws-lc and jemalloc.
this fixes the build on current staging-next.
---
 pkgs/by-name/ya/yarn-zpm/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ya/yarn-zpm/package.nix b/pkgs/by-name/ya/yarn-zpm/package.nix
index 0b5de2a5eec3..ddbaecd08c8d 100644
--- a/pkgs/by-name/ya/yarn-zpm/package.nix
+++ b/pkgs/by-name/ya/yarn-zpm/package.nix
@@ -8,7 +8,10 @@
   rustPlatform,
   versionCheckHook,
   stdenv,
+  pkg-config,
+  aws-lc,
   cacert,
+  rust-jemalloc-sys,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -27,6 +30,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoBuildFlags = [ "--package=zpm" ];
   cargoTestFlags = [ "--package=zpm" ];
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    aws-lc
+    rust-jemalloc-sys
+  ];
+
   env = {
     SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
   };
