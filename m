From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kvrocks: fix build
Date: Fri, 07 Aug 2026 22:26:21 +0000
Message-ID: <550324.patch.0bc573d060ea@nixpkgs.nixlore.dev>
In-Reply-To: <550324@nixpkgs.nixlore.dev>
References: <550324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550324/commits/0bc573d060ead03364153830fa82624038d95380
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build with jsoncons 1.9.0
---
 pkgs/by-name/kv/kvrocks/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/kv/kvrocks/package.nix b/pkgs/by-name/kv/kvrocks/package.nix
index 39bad91529f8..f11e69b5fb21 100644
--- a/pkgs/by-name/kv/kvrocks/package.nix
+++ b/pkgs/by-name/kv/kvrocks/package.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
 
   # keep-sorted start
   cmake,
@@ -119,6 +120,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
+  patches = [
+    # Fix build with jsoncons 1.9.0
+    (fetchpatch {
+      url = "https://github.com/apache/kvrocks/commit/50cd1f0da4c3eb8f8c86bad080410e556f18fc98.patch";
+      hash = "sha256-uqaVvBP4XOUvRJZGeHKLKQj0TVoKvxN24KhnNj5ebaM=";
+    })
+  ];
+
   postPatch = ''
     # Replace FetchContent-based cmake files with system library finders
     ${mkCmakeFile "rocksdb" {
