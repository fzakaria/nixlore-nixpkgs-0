From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustus: fix build with system zstd and jemalloc
Date: Mon, 09 Nov 2026 21:26:25 +0000
Message-ID: <585702.patch.75fd31a76174@nixpkgs.nixlore.dev>
In-Reply-To: <585702@nixpkgs.nixlore.dev>
References: <585702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585702/commits/75fd31a76174f5817c8dca9ff1e448f8e6f49d9c
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustus/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ru/rustus/package.nix b/pkgs/by-name/ru/rustus/package.nix
index a00c5632cec4..a3fb9be11c37 100644
--- a/pkgs/by-name/ru/rustus/package.nix
+++ b/pkgs/by-name/ru/rustus/package.nix
@@ -6,6 +6,8 @@
   pkg-config,
   openssl,
   rdkafka,
+  rust-jemalloc-sys,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -39,6 +41,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl
     rdkafka
+    rust-jemalloc-sys
+    zstd
   ];
 
   passthru.updateScript = nix-update-script { };
