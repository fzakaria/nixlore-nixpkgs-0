From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libad9361: backport cmake < 3.5 fix
Date: Thu, 09 Oct 2025 14:17:14 +0000
Message-ID: <450307.patch.b2feb680af4f@nixpkgs.nixlore.dev>
In-Reply-To: <450307@nixpkgs.nixlore.dev>
References: <450307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450307/commits/b2feb680af4f1a135eb16c1737b1faac2859d8f5
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports the libad9361 commit that raises the minimum cmake version to
3.10, so the newest version of cmake doesn't complain about having
removed cmake < 3.5 compatibility anymore.
---
 pkgs/by-name/li/libad9361/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libad9361/package.nix b/pkgs/by-name/li/libad9361/package.nix
index 6b0e62dcd159..238ae8efccdb 100644
--- a/pkgs/by-name/li/libad9361/package.nix
+++ b/pkgs/by-name/li/libad9361/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   libiio,
 }:
@@ -21,6 +22,13 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libiio ];
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/analogdevicesinc/libad9361-iio/pull/133/commits/81e91e78c8736f20efedf28de12820b5750735f4.patch";
+      hash = "sha256-puDOekOWg/pYhrVRP0W1FcSSbOnFLa72odf4ccXeias=";
+    })
+  ];
+
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Fix iio include path on darwin to match linux
     for i in test/*.c; do
