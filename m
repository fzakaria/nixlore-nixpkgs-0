From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] easytier: backport platform-verifier
Date: Wed, 21 Oct 2026 18:27:28 +0000
Message-ID: <576942.patch.710e9f19e5c6@nixpkgs.nixlore.dev>
In-Reply-To: <576942@nixpkgs.nixlore.dev>
References: <576942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576942/commits/710e9f19e5c657109baa5570235a7f11eef35c34
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/by-name/ea/easytier/package.nix            | 17 +++++++++++++++--
 .../easytier/system-certificates-lockfile.patch | 11 +++++++++++
 2 files changed, 26 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ea/easytier/system-certificates-lockfile.patch

diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index 1f5d67f164df..2a97d3ad67c6 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-t/a4V1pMoqr9fVfMGHJUfJPk8VD+mbOxB2Cvb2lsX9Q=";
   };
 
-  cargoHash = "sha256-/dVCPkDGgvDEUnCb1EfH2Y0Yn48h4mYuUben0GNwvoo=";
+  cargoHash = "sha256-OFZzj01FnVQ7MLOGEj0Nbin5De5Tm1cmV4wBEeOdEQg=";
 
   patches = [
     # TODO: remove after next release
@@ -41,8 +41,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Building easytier-web next to the CLI enables two rustls backends, which
     # makes HTTPS peer discovery panic; backport of EasyTier/EasyTier#2648.
     ./0002-rustls-select-ring-provider-explicitly.patch
+    # NOTE: Remove with system-certificates-lockfile.patch.
+    (fetchpatch2 {
+      name = "system-certificates.patch";
+      url = "https://github.com/EasyTier/EasyTier/commit/82dd835c268f6c21405325cdf041e11682e975d0.patch?full_index=1";
+      excludes = [ "Cargo.lock" ];
+      hash = "sha256-xKpUY3KQTpYlk50ydZnRt/i5aaPNqW+BQtwDMlh1d6c=";
+    })
   ];
 
+  cargoPatches = [ ./system-certificates-lockfile.patch ];
+
   nativeBuildInputs = [
     protobuf
     rustPlatform.bindgenHook
@@ -51,7 +60,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildNoDefaultFeatures = stdenv.hostPlatform.isMips;
-  buildFeatures = lib.optional stdenv.hostPlatform.isMips "mips" ++ lib.optional withQuic "quic";
+  buildFeatures = [
+    "system-certificates"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isMips "mips"
+  ++ lib.optional withQuic "quic";
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd easytier-cli \
diff --git a/pkgs/by-name/ea/easytier/system-certificates-lockfile.patch b/pkgs/by-name/ea/easytier/system-certificates-lockfile.patch
new file mode 100644
index 000000000000..c0724e2f71fd
--- /dev/null
+++ b/pkgs/by-name/ea/easytier/system-certificates-lockfile.patch
@@ -0,0 +1,11 @@
+diff --git a/Cargo.lock b/Cargo.lock
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -2705,6 +2705,7 @@ dependencies = [
+  "ring",
+  "rustls",
++ "rustls-platform-verifier",
+  "serde",
+  "serde_json",
+  "sha2 0.11.0",
+  "smoltcp",
