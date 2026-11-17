From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mountpoint-s3: fix build with system libraries
Date: Tue, 17 Nov 2026 13:00:12 +0000
Message-ID: <589504.patch.d1d0d417d7a3@nixpkgs.nixlore.dev>
In-Reply-To: <589504@nixpkgs.nixlore.dev>
References: <589504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589504/commits/d1d0d417d7a33809ce0b653639ebe1d89d031820
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mo/mountpoint-s3/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mountpoint-s3/package.nix b/pkgs/by-name/mo/mountpoint-s3/package.nix
index 4c6e805ac802..c749d33eb928 100644
--- a/pkgs/by-name/mo/mountpoint-s3/package.nix
+++ b/pkgs/by-name/mo/mountpoint-s3/package.nix
@@ -1,10 +1,13 @@
 {
   lib,
+  aws-lc,
   fetchFromGitHub,
   rustPlatform,
   cmake,
   fuse3,
+  libgit2,
   pkg-config,
+  rust-jemalloc-sys,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -30,7 +33,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
     rustPlatform.bindgenHook
   ];
-  buildInputs = [ fuse3 ];
+  buildInputs = [
+    fuse3
+    libgit2
+    rust-jemalloc-sys
+  ];
+
+  # aws-lc-sys is only pulled in by test dependencies
+  checkInputs = [ aws-lc ];
 
   # The S3CrtClient doctest in mountpoint-s3-client constructs a real client,
   # which requires a TLS trust store unavailable in the sandbox.
