From: "tijove" <178484803+tijove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarfs: fix build with libarchive 3.8.10
Date: Wed, 11 Nov 2026 14:56:00 +0000
Message-ID: <586760.patch.ccd8c0c70f70@nixpkgs.nixlore.dev>
In-Reply-To: <586760@nixpkgs.nixlore.dev>
References: <586760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586760/commits/ccd8c0c70f70541a74f5b25489d97daa69d0c67b
X-GitHub-Login: tijove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since libarchive 3.8.10, archive_write_close() fails for a writer that
already failed, and dwarfsextract aborted with std::terminate() in that
path. Apply the upstream fix, mhx/dwarfs#391.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/dw/dwarfs/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/dw/dwarfs/package.nix b/pkgs/by-name/dw/dwarfs/package.nix
index 5e8758958e17..5c0696f5f61d 100644
--- a/pkgs/by-name/dw/dwarfs/package.nix
+++ b/pkgs/by-name/dw/dwarfs/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   stdenv,
   bison,
   boost,
@@ -43,6 +44,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-dz7fIBcVBBzGs9IWJ5stmyxJvtWXU2zTxJX/Tm+A6Zk=";
   };
 
+  patches = [
+    # libarchive 3.8.10 makes archive_write_close() fail after a failed write,
+    # which made dwarfsextract call std::terminate(). https://github.com/mhx/dwarfs/pull/391
+    (fetchpatch {
+      url = "https://github.com/mhx/dwarfs/commit/0f5a7720f03dbb2e2fb12300272826fb458aac5f.patch?full_index=1";
+      hash = "sha256-laGlfPZgfG5Xn8Se/7XTK3wYg0hhsOMQhzWTlwBZQR8=";
+    })
+  ];
+
   cmakeFlags = [
     "-DNIXPKGS_DWARFS_VERSION_OVERRIDE=v${finalAttrs.version}" # see https://github.com/mhx/dwarfs/issues/155
 
