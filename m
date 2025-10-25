From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stalwart-mail: Fix RiscV cross-compilation
Date: Sat, 25 Oct 2025 11:42:52 +0000
Message-ID: <455511.patch.1dda4a087c5f@nixpkgs.nixlore.dev>
In-Reply-To: <455511@nixpkgs.nixlore.dev>
References: <455511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455511/commits/1dda4a087c5faacc62433871bf5f66c2b1aa34fb
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-mail/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
index e99bccc85287..e5b3bf0d62a6 100644
--- a/pkgs/by-name/st/stalwart-mail/package.nix
+++ b/pkgs/by-name/st/stalwart-mail/package.nix
@@ -31,8 +31,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-pjmAIC7g8SbMxZvTgaXH8GrRPhITDjC5psJpfT+vV6M=";
 
-  nativeBuildInputs = [
+  depsBuildBuild = [
     pkg-config
+    zstd
+  ];
+
+  nativeBuildInputs = [
     protobuf
     rustPlatform.bindgenHook
   ];
