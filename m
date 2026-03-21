From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iamb: temporary fix for matrix-sdk-sqlite failure
Date: Sat, 21 Mar 2026 17:29:51 +0000
Message-ID: <501997.patch.6a8a32481c1b@nixpkgs.nixlore.dev>
In-Reply-To: <501997@nixpkgs.nixlore.dev>
References: <501997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501997/commits/6a8a32481c1bc5daf8438faf5836a4f25dbca7d6
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a patch to increase the recursion limit for the crate while matrix-sdk-sqlite figures out a more durable solution.
---
 ...rsion-limit-to-fix-matrix-sdk-sqlite.patch | 25 +++++++++++++++++++
 pkgs/by-name/ia/iamb/package.nix              |  4 +++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ia/iamb/0001-increase-recursion-limit-to-fix-matrix-sdk-sqlite.patch

diff --git a/pkgs/by-name/ia/iamb/0001-increase-recursion-limit-to-fix-matrix-sdk-sqlite.patch b/pkgs/by-name/ia/iamb/0001-increase-recursion-limit-to-fix-matrix-sdk-sqlite.patch
new file mode 100644
index 000000000000..0f0dea263884
--- /dev/null
+++ b/pkgs/by-name/ia/iamb/0001-increase-recursion-limit-to-fix-matrix-sdk-sqlite.patch
@@ -0,0 +1,25 @@
+From 979dcc049c1d8b8b537ddf42133dba38ef17ee7f Mon Sep 17 00:00:00 2001
+From: azban <me@azban.net>
+Date: Sat, 21 Mar 2026 11:23:30 -0600
+Subject: [PATCH] increase recursion limit to fix matrix-sdk-sqlite
+
+This is a temporary fix for build errors in the matrix-sdk-sqlite dependency. A more durable fix should be checked for in https://github.com/matrix-org/matrix-rust-sdk/issues/6254.
+---
+ src/main.rs | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/main.rs b/src/main.rs
+index 0a316c7..794f838 100644
+--- a/src/main.rs
++++ b/src/main.rs
+@@ -15,6 +15,7 @@
+ #![allow(clippy::needless_return)]
+ #![allow(clippy::result_large_err)]
+ #![allow(clippy::bool_assert_comparison)]
++#![recursion_limit = "256"]
+ use std::collections::VecDeque;
+ use std::convert::TryFrom;
+ use std::fmt::Display;
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/ia/iamb/package.nix b/pkgs/by-name/ia/iamb/package.nix
index d4dc072cece4..8a15554b29cf 100644
--- a/pkgs/by-name/ia/iamb/package.nix
+++ b/pkgs/by-name/ia/iamb/package.nix
@@ -19,6 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-nvEOtV1Y5K9E1Lj+bPnQ6k1AneDM9OT3RbV3Urm/1Qs=";
   };
 
+  patches = [
+    ./0001-increase-recursion-limit-to-fix-matrix-sdk-sqlite.patch
+  ];
+
   cargoHash = "sha256-uWYNFNoCiqw6gYuHZWmZmZVs7lKNvhzjwEyxgcbvv+8=";
 
   nativeBuildInputs = [
