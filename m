From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nix-plugins: build with nix 2.34
Date: Mon, 19 Oct 2026 21:16:52 +0000
Message-ID: <576127.patch.638c1802a0a9@nixpkgs.nixlore.dev>
In-Reply-To: <576127@nixpkgs.nixlore.dev>
References: <576127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576127/commits/638c1802a0a97ee5e7d8cd936938cb5bbd8a55cc
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yifei Sun <ysun@hey.com>
---
 pkgs/by-name/ni/nix-plugins/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-plugins/package.nix b/pkgs/by-name/ni/nix-plugins/package.nix
index adf934991061..2fc40f61e252 100644
--- a/pkgs/by-name/ni/nix-plugins/package.nix
+++ b/pkgs/by-name/ni/nix-plugins/package.nix
@@ -2,8 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   nixVersions,
-  nixComponents ? nixVersions.nixComponents_2_31,
+  nixComponents ? nixVersions.nixComponents_2_34,
   cmake,
   pkg-config,
   boost,
@@ -20,6 +21,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1P5oVXSx/hGK5MB2grxWtmqsKGtTEmT1XD5+NSsLFUw=";
   };
 
+  patches = [
+    # nix 2.33 support, https://github.com/shlevy/nix-plugins/pull/25
+    (fetchpatch2 {
+      url = "https://github.com/shlevy/nix-plugins/commit/75b5f1d79923243759ddb8261df7d24df8ad2d5b.patch?full_index=1";
+      hash = "sha256-mt7Zy5N7/gPEAsaURUPhhI3vM8ML7wYMa6sGy5wie+o=";
+    })
+    # nix 2.34 support, https://github.com/shlevy/nix-plugins/pull/26
+    (fetchpatch2 {
+      url = "https://github.com/shlevy/nix-plugins/commit/51ab78357ab6eb1f382c3f64bdb8fbaf742d8dec.patch?full_index=1";
+      includes = [ "extra-builtins.cc" ];
+      hash = "sha256-/+fuq/OEDpOy2x6vMfSXfUqXn66r10CuD6ZOnZyk8Fc=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
