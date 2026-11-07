From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-addr2line: enable structuredAttrs
Date: Sat, 07 Nov 2026 14:14:30 +0000
Message-ID: <584506.patch.c772decd4835@nixpkgs.nixlore.dev>
In-Reply-To: <584506@nixpkgs.nixlore.dev>
References: <584506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584506/commits/c772decd4835aff28403de1862dace5d52aba9be
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-addr2line/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rust-addr2line/package.nix b/pkgs/by-name/ru/rust-addr2line/package.nix
index 4b0d5dce9441..a775825eaac0 100644
--- a/pkgs/by-name/ru/rust-addr2line/package.nix
+++ b/pkgs/by-name/ru/rust-addr2line/package.nix
@@ -10,6 +10,8 @@ rustPlatform.buildRustPackage rec {
   pname = "rust-addr2line";
   version = "0.26.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "gimli-rs";
     repo = "addr2line";
@@ -17,7 +19,10 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-+GrX5/AgKlU0rNIKkt4XAQFab6G6F4DN4Qkol8Jd5DQ=";
   };
 
-  cargoBuildFlags = "--bin addr2line --features bin";
+  cargoBuildFlags = [
+    "--bin=addr2line"
+    "--features=bin"
+  ];
 
   cargoHash = "sha256-aC69kyyMNwifIsjRPCgKxqguKtU7zSN8Mn9tChXykNo=";
 
