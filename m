From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-plugins: bump to nix 2.30 but also make the nixComponents overridable
Date: Tue, 26 Aug 2025 07:32:51 +0000
Message-ID: <437034.patch.cb08c0f9c89d@nixpkgs.nixlore.dev>
In-Reply-To: <437034@nixpkgs.nixlore.dev>
References: <437034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437034/commits/cb08c0f9c89d7b2b9b704cc6d8cba48d8d18f0f7
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this allows to adjust plugins to the wanted version
---
 pkgs/by-name/ni/nix-plugins/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-plugins/package.nix b/pkgs/by-name/ni/nix-plugins/package.nix
index 918734291ffd..e9fb5d62d1f5 100644
--- a/pkgs/by-name/ni/nix-plugins/package.nix
+++ b/pkgs/by-name/ni/nix-plugins/package.nix
@@ -2,7 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   nixVersions,
+  nixComponents ? nixVersions.nixComponents_2_30,
   cmake,
   pkg-config,
   boost,
@@ -19,13 +21,25 @@ stdenv.mkDerivation rec {
     hash = "sha256-C4VqKHi6nVAHuXVhqvTRRyn0Bb619ez4LzgUWPH1cbM=";
   };
 
+  patches = [
+    # https://github.com/shlevy/nix-plugins/pull/22
+    (fetchpatch2 {
+      name = "fix-build-nix-2.28.patch";
+      url = "https://github.com/shlevy/nix-plugins/commit/7279e18911fede252b95765d3920dd38b206271a.patch";
+      hash = "sha256-Mwjxg7IUVrBefGz1iRJBGqkVCDqG1v8qT4StrINkXH8=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
 
   buildInputs = [
-    nixVersions.nix_2_24
+    nixComponents.nix-expr
+    nixComponents.nix-main
+    nixComponents.nix-store
+    nixComponents.nix-cmd
     boost
   ];
 
