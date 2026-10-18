From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mint: fix compat with Crystal 1.21
Date: Sun, 18 Oct 2026 02:19:09 +0000
Message-ID: <575465.patch.f0672c53e047@nixpkgs.nixlore.dev>
In-Reply-To: <575465@nixpkgs.nixlore.dev>
References: <575465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575465/commits/f0672c53e0471adc69df3c6b7e784b90f005f111
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mint/package.nix |  9 +++++++++
 pkgs/by-name/mi/mint/shards.nix  | 20 ++++++++++----------
 2 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mi/mint/package.nix b/pkgs/by-name/mi/mint/package.nix
index 7a67d556741d..fcf658e3b090 100644
--- a/pkgs/by-name/mi/mint/package.nix
+++ b/pkgs/by-name/mi/mint/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   crystal,
   libxml2,
   openssl,
@@ -19,6 +20,14 @@ crystal.buildCrystalPackage rec {
 
   format = "shards";
 
+  patches = [
+    # Update ameba for compat with Crystal 1.21; remove with next release.
+    (fetchpatch {
+      url = "https://github.com/mint-lang/mint/commit/f5c71b25db08811a0129dbf9b342f8ab42b6342a.patch?full_index=1";
+      hash = "sha256-Llht8LL2QVHSJv4imbNXy/FWABAixczSVa6UNd4DLDI=";
+    })
+  ];
+
   # Update with
   #   nix-shell -p crystal2nix --run crystal2nix
   # with mint's shard.lock file in the current directory
diff --git a/pkgs/by-name/mi/mint/shards.nix b/pkgs/by-name/mi/mint/shards.nix
index 4fb68ebe0329..f93d75892088 100644
--- a/pkgs/by-name/mi/mint/shards.nix
+++ b/pkgs/by-name/mi/mint/shards.nix
@@ -1,30 +1,30 @@
 {
-  admiral = {
+  "admiral" = {
     url = "https://github.com/jwaldrip/admiral.cr.git";
     rev = "v1.12.1";
     sha256 = "0x8v9i8ixs7xcwz35kdlqvz0pfm1cqzm6gvwdjfrps0drisk7f6i";
   };
-  ameba = {
+  "ameba" = {
     url = "https://github.com/crystal-ameba/ameba.git";
-    rev = "37fe65d0d86477ecd6cf0bab2d519f2235fea6b5";
-    sha256 = "135jlnxqgg5haxfp5wprw3s0hqhhay2k22vgy2fy6vilk8rlcy7w";
+    rev = "v1.7.0";
+    sha256 = "0blfyizcajyrgbfxhiwnvf1xmz3wfx6kpf9jf8x7daxihany4r9z";
   };
-  ansi-escapes = {
+  "ansi-escapes" = {
     url = "https://github.com/gtramontina/ansi-escapes.cr.git";
     rev = "v1.0.0";
     sha256 = "106cy7bq0j438cfs0zqcxhj84msjj9dybxlcjr8qhs1fpm02s00b";
   };
-  baked_file_system = {
+  "baked_file_system" = {
     url = "https://github.com/schovi/baked_file_system.git";
-    rev = "ea0b659f43d7ce00bde66e8a87eeb4d5a112621b";
-    sha256 = "0zxwmznmh8aazjhlf9j5nxqnij74hb2j4kad48p706bzv3m5bymg";
+    rev = "v0.11.0";
+    sha256 = "0l9jrbymjqj87050zrdwk1yncv008zyyidh3djj3ifxfj0554rx6";
   };
-  dotenv = {
+  "dotenv" = {
     url = "https://github.com/gdotdesign/cr-dotenv.git";
     rev = "v1.0.0";
     sha256 = "00pdawysns1w1iqwh6j3shilpwh41ljz1chsqkacn6dj2yn21n0r";
   };
-  markd = {
+  "markd" = {
     url = "https://github.com/icyleaf/markd.git";
     rev = "v0.5.0";
     sha256 = "1a677z57kwjq6lp4ws7br1ga8jgpgi8990glhd1r8756bdyd8mg0";
