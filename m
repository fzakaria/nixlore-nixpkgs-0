From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cling: fix regression from Nixpkgs upgrading to GCC 15
Date: Thu, 28 May 2026 23:40:43 +0000
Message-ID: <525392.patch.6e0b2d00dc3a@nixpkgs.nixlore.dev>
In-Reply-To: <525392@nixpkgs.nixlore.dev>
References: <525392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525392/commits/6e0b2d00dc3aa9c62f2b6ab7dc95ddc3f7776b1d
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cling/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cling/package.nix b/pkgs/by-name/cl/cling/package.nix
index c22c4c87a2c2..32b32f810b94 100644
--- a/pkgs/by-name/cl/cling/package.nix
+++ b/pkgs/by-name/cl/cling/package.nix
@@ -20,8 +20,9 @@
   # build Cling against.
   clangStdenv,
 
-  # For runtime C++ standard library
-  gcc-unwrapped,
+  # For runtime C++ standard library.
+  # Cling's embedded clang 18 can't handle GCC 15+ headers, so pin to GCC 14.
+  gcc14,
 
   # Build with debug symbols
   debug ? false,
@@ -33,6 +34,7 @@
 
 let
   stdenv = clangStdenv;
+  gcc-unwrapped = gcc14.cc;
 
   version = "1.2";
 
