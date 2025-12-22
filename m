From: "clotodex" <clotodex@online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] earbuds: 0.1.9-unstable-2024-06-28 -> 0.2.0
Date: Mon, 22 Dec 2025 08:25:32 +0000
Message-ID: <473215.patch.cdbe4a80d4da@nixpkgs.nixlore.dev>
In-Reply-To: <473215@nixpkgs.nixlore.dev>
References: <473215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473215/commits/cdbe4a80d4da3a4278a643d67c49844a9f97ccd1
X-GitHub-Login: clotodex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/earbuds/fix-daemon.patch | 26 ------------------------
 pkgs/by-name/ea/earbuds/package.nix      | 13 ++++--------
 2 files changed, 4 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/ea/earbuds/fix-daemon.patch

diff --git a/pkgs/by-name/ea/earbuds/fix-daemon.patch b/pkgs/by-name/ea/earbuds/fix-daemon.patch
deleted file mode 100644
index bb0ba90c4949..000000000000
--- a/pkgs/by-name/ea/earbuds/fix-daemon.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From 6f52bee7f71e253b0504164fc268750116945108 Mon Sep 17 00:00:00 2001
-From: griffi-gh <prasol258@gmail.com>
-Date: Mon, 4 Nov 2024 00:43:49 +0100
-Subject: [PATCH] fix daemon autostart
-
----
- src/daemon_utils.rs | 6 +++++-
- 1 file changed, 5 insertions(+), 1 deletion(-)
-
-diff --git a/src/daemon_utils.rs b/src/daemon_utils.rs
-index cd8f49b..f56e100 100644
---- a/src/daemon_utils.rs
-+++ b/src/daemon_utils.rs
-@@ -13,7 +13,11 @@ use nix::{
- pub fn start() -> bool {
-     let curr_exe = env::current_exe().expect("Couldn't get current executable!");
-     let mut cmd = Command::new("nohup");
--    let cmd = cmd.arg(curr_exe).arg("-d").arg("--no-fork").arg("-q");
-+    let cmd = cmd
-+        .arg(curr_exe)
-+        .arg("--daemon").arg("true")
-+        .arg("--no-fork").arg("true")
-+        .arg("--quiet").arg("true");
-     cmd.stdout(Stdio::null());
-     cmd.stderr(Stdio::null());
-     let status = cmd.spawn();
diff --git a/pkgs/by-name/ea/earbuds/package.nix b/pkgs/by-name/ea/earbuds/package.nix
index d1331b2f3142..00f3d24d53ca 100644
--- a/pkgs/by-name/ea/earbuds/package.nix
+++ b/pkgs/by-name/ea/earbuds/package.nix
@@ -11,21 +11,16 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "earbuds";
-  version = "0.1.9-unstable-2024-06-28";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "JojiiOfficial";
     repo = "LiveBudsCli";
-    rev = "df46706e44fa9e7de355b11eab4cc850efe968a3";
-    hash = "sha256-IEor7aZnwCA6Rg2gXIYSQ65hV/jJOKehujOSZnVzVis=";
+    rev = "ba71146858bc9bcf2574d380327a8b3828916b04";
+    hash = "sha256-x0PXOWj77VgJDPY4j+1PRg0M7+vIYSk+6yfj8s0UKx8=";
   };
 
-  # fix daemon autostart not working
-  patches = [
-    ./fix-daemon.patch
-  ];
-
-  cargoHash = "sha256-Y1pMmWxfXGcEFPj05/BpXQvd199O5l6hJmePNxMQc/Y=";
+  cargoHash = "sha256-N0/VtqulNRsuoiKcw1LMWTpYNLfX9IiU+hSDlm3ZP1Y=";
 
   nativeBuildInputs = [
     installShellFiles
