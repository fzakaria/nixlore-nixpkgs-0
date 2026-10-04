From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] zizmor: build with Rust 1.97
Date: Sun, 04 Oct 2026 20:46:23 +0000
Message-ID: <570278.patch.519d88127485@nixpkgs.nixlore.dev>
In-Reply-To: <570278@nixpkgs.nixlore.dev>
References: <570278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570278/commits/519d8812748522667f47db0b635b6812fbb4a80d
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's needed to build recent versions of Zizmor.

Not-cherry-picked-because: unstable switched the default Rust platform so the explicit upgrade is not needed
---
 pkgs/by-name/zi/zizmor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zizmor/package.nix b/pkgs/by-name/zi/zizmor/package.nix
index b6672bd42191..fa7470e635c0 100644
--- a/pkgs/by-name/zi/zizmor/package.nix
+++ b/pkgs/by-name/zi/zizmor/package.nix
@@ -5,11 +5,11 @@
   rust-jemalloc-sys,
   installShellFiles,
   nix-update-script,
-  rustPlatform,
+  rustPackages_1_97,
   versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zizmor";
   version = "1.25.2";
 
