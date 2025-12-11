From: "Neil Mayhew" <nix@neil.mayhew.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpad: patch to fix AM_GETTEXT autoconf errors
Date: Thu, 11 Dec 2025 03:02:53 +0000
Message-ID: <469800.patch.468616a41c88@nixpkgs.nixlore.dev>
In-Reply-To: <469800@nixpkgs.nixlore.dev>
References: <469800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469800/commits/468616a41c88de162724245c0ecab7c22c6dc6cf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8175b0c5f8759a19d2d327f1f7ad651291096167)
---
 pkgs/by-name/xp/xpad/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/xp/xpad/package.nix b/pkgs/by-name/xp/xpad/package.nix
index 1430aa34d13f..b17e185aac26 100644
--- a/pkgs/by-name/xp/xpad/package.nix
+++ b/pkgs/by-name/xp/xpad/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch2,
   autoreconfHook,
   pkg-config,
   wrapGAppsHook3,
@@ -20,6 +21,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8mBSMIhQxAaxWtuNhqzTli7xCvIrQnuxpc/07slvguk=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://git.launchpad.net/~neil.mayhew/xpad/+git/xpad-1/patch/?id=637c7b51f1b09a28553a926f594f626d363c526a";
+      hash = "sha256-ipebPkCpgj+5vvFS7QciZgH0CTZS12FdeVILfDReVsY=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
