From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsbkb: 1.4 -> 1.9
Date: Mon, 27 Apr 2026 13:54:12 +0000
Message-ID: <514034.patch.23ab3d422950@nixpkgs.nixlore.dev>
In-Reply-To: <514034@nixpkgs.nixlore.dev>
References: <514034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514034/commits/23ab3d422950771d8fe7b466afe80c745f3b7e6a
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsbkb/package.nix | 10 +++-------
 pkgs/by-name/rs/rsbkb/time.patch  | 28 ----------------------------
 2 files changed, 3 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/rs/rsbkb/time.patch

diff --git a/pkgs/by-name/rs/rsbkb/package.nix b/pkgs/by-name/rs/rsbkb/package.nix
index e39ee555655e..24beb2ccb9f7 100644
--- a/pkgs/by-name/rs/rsbkb/package.nix
+++ b/pkgs/by-name/rs/rsbkb/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "1.4";
+  version = "1.9";
 in
 rustPlatform.buildRustPackage {
   pname = "rsbkb";
@@ -16,14 +16,10 @@ rustPlatform.buildRustPackage {
     owner = "trou";
     repo = "rsbkb";
     rev = "release-${version}";
-    hash = "sha256-c5+Q/y2tZfhXQIAs1W67/xfB+qz1Xn33tKXRGDAi3qs=";
+    hash = "sha256-zY8pvpz1Sg/dOb65MR/Z+rIFStwHsZ53OtybKGbjM+o=";
   };
 
-  cargoPatches = [
-    ./time.patch
-  ];
-
-  cargoHash = "sha256-fg8LQXqmw5GXiQe7ZVciORWI/yhKAhywolpapNpHXZY=";
+  cargoHash = "sha256-loHsF4fCefT6I0WAbUuP2wmFAdXHNuZokoBQG65ZyoA=";
 
   # Setup symlinks for all the utilities,
   # busybox style
diff --git a/pkgs/by-name/rs/rsbkb/time.patch b/pkgs/by-name/rs/rsbkb/time.patch
deleted file mode 100644
index 0ff4f3aa6a2e..000000000000
--- a/pkgs/by-name/rs/rsbkb/time.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index a23d825..183db77 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -564,9 +564,9 @@ checksum = "3369f5ac52d5eb6ab48c6b4ffdc8efbcad6b89c765749064ba298f2c68a16a76"
-
- [[package]]
- name = "time"
--version = "0.3.34"
-+version = "0.3.36"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "c8248b6521bb14bc45b4067159b9b6ad792e2d6d754d6c41fb50e29fefe38749"
-+checksum = "5dfd88e563464686c916c7e46e623e520ddc6d79fa6641390f2e3fa86e83e885"
- dependencies = [
-  "deranged",
-  "itoa",
-@@ -587,9 +587,9 @@ checksum = "ef927ca75afb808a4d64dd374f00a2adf8d0fcff8e7b184af886c3c87ec4a3f3"
-
- [[package]]
- name = "time-macros"
--version = "0.2.17"
-+version = "0.2.18"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "7ba3a3ef41e6672a2f0f001392bb5dcd3ff0a9992d618ca761a11c3121547774"
-+checksum = "3f252a68540fde3a3877aeea552b832b40ab9a69e318efd078774a01ddee1ccf"
- dependencies = [
-  "num-conv",
-  "time-core",
