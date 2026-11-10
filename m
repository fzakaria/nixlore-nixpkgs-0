From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svix-server: fix build with system jemalloc
Date: Tue, 10 Nov 2026 06:46:06 +0000
Message-ID: <585948.patch.92d476151aa1@nixpkgs.nixlore.dev>
In-Reply-To: <585948@nixpkgs.nixlore.dev>
References: <585948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585948/commits/92d476151aa183bbd160888a820b3dea804b5f5e
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svix-server/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sv/svix-server/package.nix b/pkgs/by-name/sv/svix-server/package.nix
index 177fe74ffb25..bb63f025700e 100644
--- a/pkgs/by-name/sv/svix-server/package.nix
+++ b/pkgs/by-name/sv/svix-server/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   openssl,
   protobuf,
+  rust-jemalloc-sys,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -27,6 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl
     protobuf
+    rust-jemalloc-sys
   ];
 
   env = {
