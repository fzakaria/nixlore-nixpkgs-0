From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncmpcpp: fix darwin build
Date: Thu, 26 Nov 2026 10:32:54 +0000
Message-ID: <593543.patch.f0c7ee72a5e1@nixpkgs.nixlore.dev>
In-Reply-To: <593543@nixpkgs.nixlore.dev>
References: <593543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593543/commits/f0c7ee72a5e10e9cad82349eeb0c84dfe4fc2a23
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncmpcpp/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/nc/ncmpcpp/package.nix b/pkgs/by-name/nc/ncmpcpp/package.nix
index 275e95f68bcc..816e6d96c6ee 100644
--- a/pkgs/by-name/nc/ncmpcpp/package.nix
+++ b/pkgs/by-name/nc/ncmpcpp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   boost187,
   libmpdclient,
   ncurses,
@@ -32,6 +33,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-w3deSy71SWWD2kZKREowZh3KMNCBfBJbrjM0vW4/GrI=";
   };
 
+  # fix darwin build
+  # https://github.com/ncmpcpp/ncmpcpp/issues/663
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/ncmpcpp/ncmpcpp/commit/10718bbfb69ad54d54324d3e4e86514815d4245c.patch";
+      excludes = [ "CHANGELOG.md" ];
+      hash = "sha256-aG+zGGpe0hUVUaBfMiPrcCeM1O7iIIgIs+50c3N1rYo=";
+    })
+  ];
+
   enableParallelBuilding = true;
 
   strictDeps = true;
