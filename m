From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toybox: add patch to fix Darwin build
Date: Thu, 05 Nov 2026 20:42:38 +0000
Message-ID: <583780.patch.2ad814bf61cb@nixpkgs.nixlore.dev>
In-Reply-To: <583780@nixpkgs.nixlore.dev>
References: <583780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583780/commits/2ad814bf61cb21effe1e7c06321b3c6da5189890
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toybox/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/to/toybox/package.nix b/pkgs/by-name/to/toybox/package.nix
index 9d9934c03e6d..590dd5ddc69b 100644
--- a/pkgs/by-name/to/toybox/package.nix
+++ b/pkgs/by-name/to/toybox/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   which,
   buildPackages,
   libxcrypt,
@@ -40,6 +41,14 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.cc.libc.static
   ];
 
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    # readahead is broken on Darwin
+    (fetchpatch {
+      url = "https://github.com/landley/toybox/commit/6a0c0ef5eeb2c43e4feef9781398c1718b8bddcb.patch";
+      hash = "sha256-D/HDQUe/kV+SwxJO9V1LZ4MUv3OfDBGEqqfIn0yXwmY=";
+    })
+  ];
+
   postPatch = "patchShebangs .";
 
   inherit extraConfig;
