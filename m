From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] git-ps-rs: 7.3.1 -> 7.3.3
Date: Mon, 25 May 2026 08:24:59 +0000
Message-ID: <523922.patch.974391085b1f@nixpkgs.nixlore.dev>
In-Reply-To: <523922@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922/commits/974391085b1fb54a863e12e17a43793942a7af2a
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

old repo: https://github.com/uptech/git-ps-rs
---
 pkgs/by-name/gi/git-ps-rs/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gi/git-ps-rs/package.nix b/pkgs/by-name/gi/git-ps-rs/package.nix
index ec525361a6ba..eaa9b6e947cb 100644
--- a/pkgs/by-name/gi/git-ps-rs/package.nix
+++ b/pkgs/by-name/gi/git-ps-rs/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchgit,
   rustPlatform,
   pkg-config,
   dbus,
@@ -9,16 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-ps-rs";
-  version = "7.3.1";
+  version = "7.3.3";
 
-  src = fetchFromGitHub {
-    owner = "uptech";
-    repo = "git-ps-rs";
-    rev = finalAttrs.version;
-    hash = "sha256-4lk6AHquWKgDk0pBaswbVShZbUDA3wO6cPakhrvrwac=";
+  __structuredAttrs = true;
+
+  src = fetchgit {
+    url = "git://git.drewdeponte.com/git-ps-rs.git";
+    tag = finalAttrs.version;
+    hash = "sha256-0Umv9BaM6bPrLlCn6rnrr195UlBDNTQc9WPJNvRTPF0=";
   };
 
-  cargoHash = "sha256-QYkEBqDwspdhSliwLwMWmybS9nd41DCjGNURnMzLzBM=";
+  cargoHash = "sha256-MZwKDqUGbzRzwiTzYqzVqaAWTNq991gG9TRJubD68Cs=";
 
   nativeBuildInputs = [ pkg-config ];
 
