From: "Andres Vargas" <zodman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat-matrix-rs: 0-unstable-2025-10-09 -> 0-unstable-2026-07-16
Date: Fri, 17 Jul 2026 02:01:59 +0000
Message-ID: <542783.patch.df6f1df4355d@nixpkgs.nixlore.dev>
In-Reply-To: <542783@nixpkgs.nixlore.dev>
References: <542783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542783/commits/df6f1df4355d8f11622820f23fde534f1b100815
X-GitHub-Login: zodman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../weechat-matrix-rs/increase-recursion-limit.patch   | 10 ----------
 pkgs/by-name/we/weechat-matrix-rs/package.nix          | 10 ++++------
 2 files changed, 4 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/by-name/we/weechat-matrix-rs/increase-recursion-limit.patch

diff --git a/pkgs/by-name/we/weechat-matrix-rs/increase-recursion-limit.patch b/pkgs/by-name/we/weechat-matrix-rs/increase-recursion-limit.patch
deleted file mode 100644
index d50e2977a003..000000000000
--- a/pkgs/by-name/we/weechat-matrix-rs/increase-recursion-limit.patch
+++ /dev/null
@@ -1,10 +0,0 @@
-diff --git a/src/lib.rs b/src/lib.rs
-index 2f1090a..205d90d 100644
---- a/src/lib.rs
-+++ b/src/lib.rs
-@@ -1,3 +1,5 @@
-+#![recursion_limit = "256"]
-+
- mod bar_items;
- mod commands;
- mod completions;
diff --git a/pkgs/by-name/we/weechat-matrix-rs/package.nix b/pkgs/by-name/we/weechat-matrix-rs/package.nix
index ed10361b7f68..9d7e595af0e6 100644
--- a/pkgs/by-name/we/weechat-matrix-rs/package.nix
+++ b/pkgs/by-name/we/weechat-matrix-rs/package.nix
@@ -12,18 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "weechat-matrix-rs";
-  version = "0-unstable-2025-10-09";
+  version = "0-unstable-2026-07-16";
 
   src = fetchFromGitHub {
     owner = "poljar";
     repo = "weechat-matrix-rs";
-    rev = "4cc5777b630ba4d6a9c964248531f283178a4717";
-    hash = "sha256-CF4xDoRYey9F8/XSW/euNb8IjZXyP6k0Nj61shsmyEo=";
+    rev = "f987e71a46827b8e69112cfb8e5977cf59fc313a";
+    hash = "sha256-Uew4rUKB9kRSE6SdswkFdjl/aumUflYf2+8WPSlg5sE=";
   };
 
-  patches = [ ./increase-recursion-limit.patch ];
-
-  cargoHash = "sha256-jAlBCmLJfWWAUHd3ySB930iqAVXMh6ueba7xS///Rt0=";
+  cargoHash = "sha256-Km6wZ2SVIAMD4WV3BHof3WouD+kxR7LKtpknu0g9Qh4=";
 
   nativeBuildInputs = [
     pkg-config
