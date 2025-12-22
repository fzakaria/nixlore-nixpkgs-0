From: "Marek Maksimczyk" <marek.maksimczyk@mandos.net.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] versatiles: 2.0.1 -> 2.3.1
Date: Mon, 22 Dec 2025 05:00:45 +0000
Message-ID: <473170.patch.b8652683e124@nixpkgs.nixlore.dev>
In-Reply-To: <473170@nixpkgs.nixlore.dev>
References: <473170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473170/commits/b8652683e124da04e7b4adb534349acb9edf154a
X-GitHub-Login: mandos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skip another test with network requirement.
---
 pkgs/by-name/ve/versatiles/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
index 6d2449b0c5e5..7ca070084d16 100644
--- a/pkgs/by-name/ve/versatiles/package.nix
+++ b/pkgs/by-name/ve/versatiles/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "versatiles";
-  version = "2.0.1"; # When updating: Replace with current version
+  version = "2.3.1"; # When updating: Replace with current version
 
   src = fetchFromGitHub {
     owner = "versatiles-org";
     repo = "versatiles-rs";
     tag = "v${version}"; # When updating: Replace with long commit hash of new version
-    hash = "sha256-qFVqikq1T6LQnOWgM66uKzFhWQbVjEuUK3N5vNvaDq4="; # When updating: Use `lib.fakeHash` for recomputing the hash once. Run: 'nix-build -A versatiles'. Swap with new hash and proceed.
+    hash = "sha256-CPzYLuKASSb2KfRzRQ6ULkcpDIcxAm9MLes6UcbBr0U="; # When updating: Use `lib.fakeHash` for recomputing the hash once. Run: 'nix-build -A versatiles'. Swap with new hash and proceed.
   };
 
-  cargoHash = "sha256-kkYdQEBydxPwxxSjTiwk4huCDK3xJ9FoyrcHL88ytfk="; # When updating: Same as above
+  cargoHash = "sha256-+fq5s2T7Q/zTSmb3ZC3TTLrxF+6aeIWnxGloP9Mx7LM="; # When updating: Same as above
 
   __darwinAllowLocalNetworking = true;
 
@@ -31,6 +31,7 @@ rustPlatform.buildRustPackage rec {
     "--skip=tools::convert::tests::test_remote2"
     "--skip=tools::probe::tests::test_remote"
     "--skip=tools::serve::tests::test_remote"
+    "--skip=tools::serve::tests::test_config"
     "--skip=utils::io::data_reader_http"
     "--skip=utils::io::data_reader_http::tests::read_range_git"
     "--skip=utils::io::data_reader_http::tests::read_range_googleapis"
