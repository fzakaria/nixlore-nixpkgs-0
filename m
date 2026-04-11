From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclone-ui: 3.5.0 -> 3.5.3
Date: Sat, 11 Apr 2026 16:08:23 +0000
Message-ID: <509012.patch.7745830a7c50@nixpkgs.nixlore.dev>
In-Reply-To: <509012@nixpkgs.nixlore.dev>
References: <509012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509012/commits/7745830a7c504a2bc20df991ff22fbe6d2f73cf0
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rclone-ui/package.nix         | 10 ++++-----
 .../remove_duplicate_dependency.patch         | 22 -------------------
 2 files changed, 4 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/rc/rclone-ui/remove_duplicate_dependency.patch

diff --git a/pkgs/by-name/rc/rclone-ui/package.nix b/pkgs/by-name/rc/rclone-ui/package.nix
index c39ce507afce..76e12d105d69 100644
--- a/pkgs/by-name/rc/rclone-ui/package.nix
+++ b/pkgs/by-name/rc/rclone-ui/package.nix
@@ -20,31 +20,29 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rclone-ui";
-  version = "3.5.0";
+  version = "3.5.3";
 
   src = fetchFromGitHub {
     owner = "rclone-ui";
     repo = "rclone-ui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U2bhhNqw2dWqyd5You1L8vTe30Q81DQd7YwHf6KcdBQ=";
+    hash = "sha256-QswFZJDWPASyqyqzYepS2bzd4K3JulA4UmK/dT9ryVo=";
   };
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
     forceGitDeps = true;
-    hash = "sha256-omZprG5ozCrwkxB7G9n82wvpF7wXz+IWPEI8FEnOJvk=";
+    hash = "sha256-SZhxTgYKfU1I/wzlktgsaMk+em7ly4ekiMvxb0ge+ZM=";
   };
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-5JlqhhrHyHGTQ+9gYLgSQm+jF8th5UYdnLvXMRPKCTY=";
+  cargoHash = "sha256-bBkFMixt7Wrchlg/odjDMdHEp7omOofcPqDwacIFyOc=";
 
   # Disable tauri bundle updater, can be removed when #389107 is merged
   patches = [ ./remove_updater.patch ];
-  # Remove duplicate tao-macros dependency causing fetchCargoVendor failure.
-  cargoPatches = [ ./remove_duplicate_dependency.patch ];
 
   postPatch = ''
     substituteInPlace src-tauri/tauri.conf.json \
diff --git a/pkgs/by-name/rc/rclone-ui/remove_duplicate_dependency.patch b/pkgs/by-name/rc/rclone-ui/remove_duplicate_dependency.patch
deleted file mode 100644
index 3ca1903867c0..000000000000
--- a/pkgs/by-name/rc/rclone-ui/remove_duplicate_dependency.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/src-tauri/Cargo.lock b/src-tauri/Cargo.lock
-index a6862ca..ab56106 100644
---- a/src-tauri/Cargo.lock
-+++ b/src-tauri/Cargo.lock
-@@ -5890,17 +5890,6 @@ dependencies = [
-  "x11-dl",
- ]
- 
--[[package]]
--name = "tao-macros"
--version = "0.1.3"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f4e16beb8b2ac17db28eab8bca40e62dbfbb34c0fcdc6d9826b11b7b5d047dfd"
--dependencies = [
-- "proc-macro2",
-- "quote",
-- "syn 2.0.111",
--]
--
- [[package]]
- name = "tao-macros"
- version = "0.1.3"
