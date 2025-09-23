From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/99] nheko: apply patch to fix rendering of replies with QT 6.9.2
Date: Tue, 23 Sep 2025 10:22:45 +0000
Message-ID: <445493.patch.e08dc6658dc4@nixpkgs.nixlore.dev>
In-Reply-To: <445493@nixpkgs.nixlore.dev>
References: <445493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445493/commits/e08dc6658dc40b964d5e499007e9d93c608628e0
X-GitHub-Login: edejong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch, nheko 0.12.1 just shows nothing where the reply
should've been in a message.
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
