From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipcat: 0.26.0 -> 0.27.1
Date: Sun, 22 Nov 2026 03:01:44 +0000
Message-ID: <591570.patch.051aac61a6dd@nixpkgs.nixlore.dev>
In-Reply-To: <591570@nixpkgs.nixlore.dev>
References: <591570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591570/commits/051aac61a6dd71ab22f7e46f4d5430891b706b71
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xrelkd/clipcat/compare/v0.26.0...v0.27.1
---
 pkgs/by-name/cl/clipcat/package.nix | 29 +++--------------------------
 1 file changed, 3 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/cl/clipcat/package.nix b/pkgs/by-name/cl/clipcat/package.nix
index 100e3948e0ef..62a474f2181c 100644
--- a/pkgs/by-name/cl/clipcat/package.nix
+++ b/pkgs/by-name/cl/clipcat/package.nix
@@ -2,10 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   rustPlatform,
-  libgit2,
-  pkg-config,
   protobuf,
   installShellFiles,
   writableTmpDirAsHomeHook,
@@ -13,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clipcat";
-  version = "0.26.0";
+  version = "0.27.1";
 
   __structuredAttrs = true;
 
@@ -21,28 +18,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "xrelkd";
     repo = "clipcat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M7B6QLyABsGoy6dbKsCx1AKEfEoDhkY/cbzGbk59TiU=";
+    hash = "sha256-mezlujoJx95FZsupNcis+sRfKU3sXSc8MGZEIRxm/uQ=";
   };
 
-  patches = [
-    # Remove lints that were removed in rustc 1.99,
-    # which fails the build with `renamed_and_removed_lints = "deny"`
-    (fetchpatch {
-      name = "drop-removed-lint.patch";
-      url = "https://github.com/xrelkd/clipcat/commit/9761d95bfa267cb1c5b28ac27c4b63572b915f04.patch";
-      hash = "sha256-ODpwBAtSCDM6M9WCxWvpl/P2DyJPNQnPj8MNEXJbbCQ=";
-    })
-    (fetchpatch {
-      name = "remove-deprecated-linter-options.patch";
-      url = "https://github.com/xrelkd/clipcat/commit/424fcef2d4e98a256d2897a2e901a9f7d28f0fd6.patch";
-      hash = "sha256-YiH0oHiEhJvfzeS6FOC+2rpCHpPXVIY0dE6vkpwicSw=";
-    })
-  ];
-
-  cargoHash = "sha256-YYlNH95A2aGVWd0vw2vmTMXTA3ornCBHbcFrg59uh3I=";
+  cargoHash = "sha256-iColBZKTNb2QWPK0QnkbA5dpvqBMv5zOjbKs1KmQ7Ks=";
 
   nativeBuildInputs = [
-    pkg-config
     protobuf
     installShellFiles
   ]
@@ -52,10 +33,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  buildInputs = [
-    libgit2
-  ];
-
   checkFlags = [
     # Some test cases interact with X11, skip them
     "--skip=test_x11_clipboard"
