From: "MCSeekeri" <mcseekeri@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geph: 0.2.61 -> 0.2.72
Date: Sat, 26 Jul 2025 14:09:57 +0000
Message-ID: <428611.patch.301ddd7f6ee5@nixpkgs.nixlore.dev>
In-Reply-To: <428611@nixpkgs.nixlore.dev>
References: <428611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428611/commits/301ddd7f6ee5d43f81e198d1f589775bfb4ddcc8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9595124422e96444710beb39ca6a4c1ad6017eaf)
---
 pkgs/by-name/ge/geph/package.nix    | 10 ++++------
 pkgs/by-name/ge/geph/test-fix.patch | 27 ---------------------------
 2 files changed, 4 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/ge/geph/test-fix.patch

diff --git a/pkgs/by-name/ge/geph/package.nix b/pkgs/by-name/ge/geph/package.nix
index e8b6ba8cdbb2..e68b537313d5 100644
--- a/pkgs/by-name/ge/geph/package.nix
+++ b/pkgs/by-name/ge/geph/package.nix
@@ -23,18 +23,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "geph5";
-  version = "0.2.61";
+  version = "0.2.72";
 
   src = fetchFromGitHub {
     owner = "geph-official";
     repo = "geph5";
     rev = "geph5-client-v${finalAttrs.version}";
-    hash = "sha256-qy1E5x5Fn+xwS5st6HkMrJu9nksXQQIyJf97FvNOKO4=";
+    hash = "sha256-+/oOQjebkn3iYi5UXFzFoe0ldu+p+nf5uEjGhk5nlNo=";
   };
 
-  cargoHash = "sha256-r97DsSsqp/KtgqtYQe92nz2qaOBcJF6w9ckfxpk8Cxg=";
-
-  patches = [ ./test-fix.patch ];
+  cargoHash = "sha256-OFSsMa/xErNB+1cvEOnGshJJEcG8ZDf9y/uYVnsVwhU=";
 
   postPatch = ''
     substituteInPlace binaries/geph5-client/src/vpn/*.sh \
@@ -64,13 +62,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   checkFlags = [
     # Wrong test
-    "--skip=traffcount::tests::test_traffic_cleanup"
     "--skip=traffcount::tests::test_traffic_count_basic"
     # Requires network
     "--skip=dns::tests::resolve_google"
     # Never finish
     "--skip=tests::test_blind_sign"
     "--skip=tests::test_generate_secret_key"
+    "--skip=tests::ping_pong"
   ];
 
   desktopItems = [
diff --git a/pkgs/by-name/ge/geph/test-fix.patch b/pkgs/by-name/ge/geph/test-fix.patch
deleted file mode 100644
index 6df6cd4e589f..000000000000
--- a/pkgs/by-name/ge/geph/test-fix.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/binaries/geph5-client/src/traffcount.rs b/binaries/geph5-client/src/traffcount.rs
-index 5c91a27..61c0b3b 100644
---- a/binaries/geph5-client/src/traffcount.rs
-+++ b/binaries/geph5-client/src/traffcount.rs
-@@ -28,14 +28,14 @@ impl TraffCount {
-     }
- 
-     // /// Create a new traffic counter with custom history length
--    // pub fn with_history(max_seconds: usize) -> Self {
--    //     let now = Instant::now();
--    //     Self {
--    //         bins: VecDeque::with_capacity(max_seconds),
--    //         window_start: now,
--    //         max_history_seconds: max_seconds,
--    //     }
--    // }
-+    pub fn with_history(max_seconds: usize) -> Self {
-+        let now = Instant::now();
-+        Self {
-+            bins: VecDeque::with_capacity(max_seconds),
-+            window_start: now,
-+            max_history_seconds: max_seconds,
-+        }
-+    }
- 
-     /// Increment the traffic count with the given number of bytes
-     pub fn incr(&mut self, bytes: f64) {
