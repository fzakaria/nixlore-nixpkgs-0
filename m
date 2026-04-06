From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frawk: fix build
Date: Mon, 06 Apr 2026 23:58:44 +0000
Message-ID: <507427.patch.2dfa67b58ace@nixpkgs.nixlore.dev>
In-Reply-To: <507427@nixpkgs.nixlore.dev>
References: <507427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507427/commits/2dfa67b58ace0ba7fb6fbe4dc0d5ee25d252694e
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frawk/fix-prefetch-read-data.patch | 13 +++++++++++++
 pkgs/by-name/fr/frawk/package.nix                  |  5 ++++-
 2 files changed, 17 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/fr/frawk/fix-prefetch-read-data.patch

diff --git a/pkgs/by-name/fr/frawk/fix-prefetch-read-data.patch b/pkgs/by-name/fr/frawk/fix-prefetch-read-data.patch
new file mode 100644
index 000000000000..6413fe62c4f9
--- /dev/null
+++ b/pkgs/by-name/fr/frawk/fix-prefetch-read-data.patch
@@ -0,0 +1,13 @@
+diff --git a/src/runtime/splitter/batch.rs b/src/runtime/splitter/batch.rs
+index 9b1bc21..d7eeaa0 100644
+--- a/src/runtime/splitter/batch.rs
++++ b/src/runtime/splitter/batch.rs
+@@ -1137,7 +1137,7 @@ mod generic {
+         macro_rules! iterate {
+             ($buf:expr) => {{
+                 #[cfg(feature = "unstable")]
+-                std::intrinsics::prefetch_read_data($buf.offset(128), 3);
++                std::intrinsics::prefetch_read_data::<_, 3>($buf.offset(128));
+                 let (s, mask, nl) = f(state, $buf);
+                 state = s;
+                 (mask, nl)
diff --git a/pkgs/by-name/fr/frawk/package.nix b/pkgs/by-name/fr/frawk/package.nix
index dda9b3554be1..26a849e95420 100644
--- a/pkgs/by-name/fr/frawk/package.nix
+++ b/pkgs/by-name/fr/frawk/package.nix
@@ -27,8 +27,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-VraFR3Mp4mPh+39hw88R0q1p5iNkcQzvhRVNPwSxzU0=";
 
   patches = [
-    # This patch comes from https://github.com/ezrosent/frawk/pull/120, which was squash-merged.
+    # Remove these two patches after frawk is updated to a version including this fix
+    # This patch comes from https://github.com/ezrosent/frawk/pull/120
     ./fix-some-compiler-warnings-errors.patch
+    # From https://github.com/ezrosent/frawk/commit/35a79dc04933f38f98a7c8f6fc89ca09724702ab
+    ./fix-prefetch-read-data.patch
   ];
 
   buildInputs = [
