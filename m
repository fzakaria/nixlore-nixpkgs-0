From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-shuttle: add missing zstd, libgit2 dependecy
Date: Sat, 07 Nov 2026 11:40:31 +0000
Message-ID: <584394.patch.fd281c06bfd1@nixpkgs.nixlore.dev>
In-Reply-To: <584394@nixpkgs.nixlore.dev>
References: <584394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584394/commits/fd281c06bfd1310e74a8834cc3ce2e20f45e7a74
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-shuttle/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-shuttle/package.nix b/pkgs/by-name/ca/cargo-shuttle/package.nix
index c76d6b282209..f6b44cafe7b4 100644
--- a/pkgs/by-name/ca/cargo-shuttle/package.nix
+++ b/pkgs/by-name/ca/cargo-shuttle/package.nix
@@ -3,8 +3,10 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  libgit2,
   openssl,
   zlib,
+  zstd,
   versionCheckHook,
   nix-update-script,
 }:
@@ -25,8 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
+    libgit2
     openssl
     zlib
+    zstd
   ];
 
   cargoBuildFlags = [
