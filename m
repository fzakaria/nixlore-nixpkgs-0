From: "Marien Zwart" <marienz@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squashfsTools: fix darwin build
Date: Tue, 24 Mar 2026 11:06:05 +0000
Message-ID: <503001.patch.5d8240903a7c@nixpkgs.nixlore.dev>
In-Reply-To: <503001@nixpkgs.nixlore.dev>
References: <503001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503001/commits/5d8240903a7c82d99c8944e169e9c61ce0e33990
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply upstream patch for a build failure in mksquashfs.c, introduced in
4.7.5.
---
 pkgs/by-name/sq/squashfsTools/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/sq/squashfsTools/package.nix b/pkgs/by-name/sq/squashfsTools/package.nix
index 389e4faeddba..7de507fb33a0 100644
--- a/pkgs/by-name/sq/squashfsTools/package.nix
+++ b/pkgs/by-name/sq/squashfsTools/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   help2man,
   lz4,
   lzo,
@@ -23,6 +24,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-rQ69sXvi6wY8yRyuQzcJZ6MvVGBbIw7vG+kYVHvfQQ8=";
   };
 
+  patches =
+    # Fixes a build failure introduced in 4.7.5. Merged upstream, drop in the next update.
+    # https://github.com/plougher/squashfs-tools/pull/356
+    lib.optional stdenv.hostPlatform.isDarwin (fetchpatch2 {
+      name = "fix-macos-build.patch";
+      url = "https://github.com/plougher/squashfs-tools/commit/f88f4a659d6ab432a57e90fe2f6191149c6b343f.patch?full_index=1";
+      hash = "sha256-NyMIlL+8aU11HPH/7jTEFAQYhgMkVCgdtKytdhplCkg=";
+    });
+
   strictDeps = true;
   nativeBuildInputs = [
     which
