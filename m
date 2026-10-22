From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-nextest: add missing system aws-lc
Date: Thu, 22 Oct 2026 19:14:40 +0000
Message-ID: <577494.patch.1032124b9fb6@nixpkgs.nixlore.dev>
In-Reply-To: <577494@nixpkgs.nixlore.dev>
References: <577494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577494/commits/1032124b9fb65eb36fc45d259d1b7e26463185c3
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to https://github.com/NixOS/nixpkgs/pull/537108 the aws-lc-sys crate
will now require a distribution of aws-lc provided by our build env to
link against.

Fixes the following error:

    thread 'main' (1382) panicked at /build/cargo-nextest-0.9.148-vendor/source-registry-0/aws-lc-sys-0.45.0/builder/main.rs:767:9:
    AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
    Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
    Re-run with `-vv` to see why each discovered candidate was rejected.
    note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/ca/cargo-nextest/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-nextest/package.nix b/pkgs/by-name/ca/cargo-nextest/package.nix
index cf6a8d373b9c..cfad66091491 100644
--- a/pkgs/by-name/ca/cargo-nextest/package.nix
+++ b/pkgs/by-name/ca/cargo-nextest/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  aws-lc,
   zstd,
   nix-update-script,
 }:
@@ -27,7 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ zstd ];
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
 
   cargoBuildFlags = [
     "-p"
