From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nheko: apply patch to fix rendering of replies with QT 6.9.2
Date: Tue, 23 Sep 2025 10:36:41 +0000
Message-ID: <445501.patch.344419621228@nixpkgs.nixlore.dev>
In-Reply-To: <445501@nixpkgs.nixlore.dev>
References: <445501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445501/commits/3444196212282df3c8294e22239581c05b39c417
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch, nheko 0.12.1 just shows nothing where the reply
should've been in a message.

(cherry picked from commit 169c2255d419870f9387faf19bd233c1b2155870)
---
 pkgs/by-name/nh/nheko/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/nh/nheko/package.nix b/pkgs/by-name/nh/nheko/package.nix
index ddf73924c487..d54028a3df54 100644
--- a/pkgs/by-name/nh/nheko/package.nix
+++ b/pkgs/by-name/nh/nheko/package.nix
@@ -22,6 +22,7 @@
   gst_all_1,
   libnice,
   qt6Packages,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -35,6 +36,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-WlWxe4utRSc9Tt2FsnhBwxzQsoDML2hvm3g5zRnDEiU=";
   };
 
+  patches = [
+    # Fixes rendering replies with QT 6.9.2
+    (fetchpatch {
+      url = "https://github.com/Nheko-Reborn/nheko/commit/2769642d3c7bd3c0d830b2f18ef6b3bf6a710bf4.patch";
+      hash = "sha256-y8aiS6h5CSJYBdsAH4jYhAyrFug7aH2H8L6rBfULnQQ=";
+    })
+  ];
+
   nativeBuildInputs = [
     asciidoc
     cmake
