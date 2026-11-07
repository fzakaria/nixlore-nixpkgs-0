From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] versatiles: fix tests on darwin
Date: Sat, 07 Nov 2026 22:48:15 +0000
Message-ID: <584731.patch.c82a6e815210@nixpkgs.nixlore.dev>
In-Reply-To: <584731@nixpkgs.nixlore.dev>
References: <584731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584731/commits/c82a6e81521011ef0ffda6659f59eae0fa163890
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/versatiles/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
index 2de44a512d6c..beacf6f55d71 100644
--- a/pkgs/by-name/ve/versatiles/package.nix
+++ b/pkgs/by-name/ve/versatiles/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   openssl,
   pkg-config,
@@ -57,6 +58,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=utils::io::data_reader_http::tests::read_range_googleapis"
     "--skip=io::data_reader_http::tests::read_range_git"
     "--skip=io::data_reader_http::tests::read_range_googleapis"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Skip tests that require `sysctl` (unavailable on macOS)
+    "--skip=tools::mosaic_tools::assemble::cli::tests::test_parse_buffer_size"
+    "--skip=tools::mosaic_tools::assemble::cli::tests::test_parse_buffer_size_boundary_percentage"
   ];
 
   nativeInstallCheckInputs = [
