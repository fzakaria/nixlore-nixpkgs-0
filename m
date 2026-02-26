From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minizip: install missing `ints.h` header
Date: Thu, 26 Feb 2026 23:19:39 +0000
Message-ID: <494513.patch.da6967b22263@nixpkgs.nixlore.dev>
In-Reply-To: <494513@nixpkgs.nixlore.dev>
References: <494513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494513/commits/da6967b22263cc24541ebfd09959dccc948dbfc4
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it, downstream builds fail to include `ints.h`.

Upstream PR: https://github.com/madler/zlib/pull/1165
---
 pkgs/by-name/mi/minizip/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/mi/minizip/package.nix b/pkgs/by-name/mi/minizip/package.nix
index 3a0984591619..6f9e53576901 100644
--- a/pkgs/by-name/mi/minizip/package.nix
+++ b/pkgs/by-name/mi/minizip/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   zlib,
   autoreconfHook,
 }:
@@ -9,6 +10,15 @@ stdenv.mkDerivation {
   pname = "minizip";
   inherit (zlib) src version;
 
+  patches = [
+    # Install missing `ints.h` header to avoid downstream build failures
+    # Upstream PR: https://github.com/madler/zlib/pull/1165
+    (fetchpatch {
+      url = "https://github.com/madler/zlib/commit/cb14dc9ade3759352417a300e6c2ed73268f1d97.patch";
+      hash = "sha256-eX06nYLRPqpkbBAOso1ynGDYs9dcRAI14cG89qXuUzo=";
+    })
+  ];
+
   patchFlags = [ "-p3" ];
 
   nativeBuildInputs = [ autoreconfHook ];
