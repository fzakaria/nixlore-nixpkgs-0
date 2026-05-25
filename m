From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inlyne: 0.5.0 -> 0.5.2
Date: Mon, 25 May 2026 21:13:53 +0000
Message-ID: <524202.patch.bc7755192748@nixpkgs.nixlore.dev>
In-Reply-To: <524202@nixpkgs.nixlore.dev>
References: <524202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524202/commits/bc7755192748b43c1c19c994c0ae5eb86a71f388
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Inlyne-Project/inlyne/compare/v0.5.0...v0.5.2

Changelog: https://github.com/Inlyne-Project/inlyne/releases/tag/v0.5.2
---
 pkgs/by-name/in/inlyne/package.nix          | 12 ++++--------
 pkgs/by-name/in/inlyne/update-metrics.patch | 14 --------------
 2 files changed, 4 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/in/inlyne/update-metrics.patch

diff --git a/pkgs/by-name/in/inlyne/package.nix b/pkgs/by-name/in/inlyne/package.nix
index 5c56664215a4..6e5b4e15de90 100644
--- a/pkgs/by-name/in/inlyne/package.nix
+++ b/pkgs/by-name/in/inlyne/package.nix
@@ -21,21 +21,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "inlyne";
-  version = "0.5.0";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "Inlyne-Project";
     repo = "inlyne";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ueE1NKbCMBUBrrdsHkwZ5Yv6LD3tQL3ZAk2O4xoYOcw=";
+    hash = "sha256-bUM9Mn/C9l6s6ucoLRo25m4PbbW3gp5d3AvO/9GTJcI=";
   };
 
-  cargoHash = "sha256-6TwMZNYvW1bBE+9PJUXQxP5Uz7VYsjyLabmaxcX9Mbk=";
-
-  cargoPatches = [
-    # update metrics dependency to fix Rust 1.94 compatibility
-    ./update-metrics.patch
-  ];
+  cargoHash = "sha256-IaaojW5PYSUwyh1iv2HrDidIV8keEykKHY61rpcCAPc=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -83,6 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         lib.makeLibraryPath [
           libGL
           libx11
+          libxkbcommon
         ]
       }
   '';
diff --git a/pkgs/by-name/in/inlyne/update-metrics.patch b/pkgs/by-name/in/inlyne/update-metrics.patch
deleted file mode 100644
index 7bfc10569354..000000000000
--- a/pkgs/by-name/in/inlyne/update-metrics.patch
+++ /dev/null
@@ -1,14 +0,0 @@
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -2409,9 +2409,9 @@ dependencies = [
- 
- [[package]]
- name = "metrics"
--version = "0.24.0"
-+version = "0.24.3"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "8ae428771d17306715c5091d446327d1cfdedc82185c65ba8423ab404e45bf10"
-+checksum = "5d5312e9ba3771cfa961b585728215e3d972c950a3eed9252aa093d6301277e8"
- dependencies = [
-  "ahash 0.8.11",
-  "portable-atomic",
