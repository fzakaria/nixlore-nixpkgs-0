From: "Venkat-Sundaraneedi" <venkat.subrahmanyam.34@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anchor: 0.31.1 -> 0.32.1
Date: Fri, 12 Dec 2025 03:41:58 +0000
Message-ID: <470048.patch.9f910c549617@nixpkgs.nixlore.dev>
In-Reply-To: <470048@nixpkgs.nixlore.dev>
References: <470048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470048/commits/9f910c5496174b7f319e805262055b07d49379d7
X-GitHub-Login: 0xgsvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to version 0.32.1.
Added new dependencies: pkg-config, openssl, systemd.
Set OPENSSL_NO_VENDOR to use system OpenSSL instead of building from source.
---
 pkgs/by-name/an/anchor/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/an/anchor/package.nix b/pkgs/by-name/an/anchor/package.nix
index dac615caa9ac..c0a55ad2d663 100644
--- a/pkgs/by-name/an/anchor/package.nix
+++ b/pkgs/by-name/an/anchor/package.nix
@@ -2,29 +2,33 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  openssl,
+  systemd,
 }:
-
 rustPlatform.buildRustPackage rec {
   pname = "anchor";
-  version = "0.31.1";
-
+  version = "0.32.1";
   src = fetchFromGitHub {
     owner = "coral-xyz";
     repo = "anchor";
     tag = "v${version}";
-    hash = "sha256-pvD0v4y7DilqCrhT8iQnAj5kBxGQVqNvObJUBzFLqzA=";
+    hash = "sha256-7YOPbMuhdssROoSG6wvwKaCFRF2ZgRLG7kwHZoY+gys=";
     fetchSubmodules = true;
   };
-
-  cargoHash = "sha256-fjhLA+utQdgR75wg+/N4VwASW6+YBHglRPj14sPHmGA=";
-
+  cargoHash = "sha256-XrVvhJ1lFLBA+DwWgTV34jufrcjszpbCgXpF+TUoEvo=";
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    openssl
+    systemd
+  ];
+  OPENSSL_NO_VENDOR = "1";
   checkFlags = [
     # the following test cases try to access network, skip them
     "--skip=tests::test_check_and_get_full_commit_when_full_commit"
     "--skip=tests::test_check_and_get_full_commit_when_partial_commit"
     "--skip=tests::test_get_anchor_version_from_commit"
   ];
-
   meta = {
     description = "Solana Sealevel Framework";
     homepage = "https://github.com/coral-xyz/anchor";
