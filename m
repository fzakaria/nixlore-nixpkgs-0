From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] util-linux: do not run unnecessary autoreconf
Date: Fri, 11 Sep 2026 05:21:25 +0000
Message-ID: <562148.patch.b1a505fe9642@nixpkgs.nixlore.dev>
In-Reply-To: <562148@nixpkgs.nixlore.dev>
References: <562148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562148/commits/b1a505fe964264c673a3c00f926383ec7494aa7a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since #402852 (and made unconditional in
41205c0e6c894e01be1958b323eb015f95076caf), we run autoreconf for
util-linux. this is because we needed to patch configure.ac. this is no
longer the case, as the patch for which we did this was accepted
upstream and we've had it since v2.42:
https://lore.kernel.org/util-linux/20250501075806.88759-1-hi@alyssa.is/.
accordingly, we can now remove this

if we still want to autoreconf for some reason, despite it not being
needed, we should at least unpin automake116x, as we have no reason to
require an old automake anymore.
---
 pkgs/by-name/ut/util-linux/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 56ada6d03da3..6daa0d3f3ca6 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -3,8 +3,6 @@
   stdenv,
   fetchurl,
   pkg-config,
-  autoconf,
-  automake116x,
   zlib,
   shadow,
   capabilitiesSupport ? stdenv.hostPlatform.isLinux,
@@ -160,8 +158,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    autoconf
-    automake116x
     installShellFiles
     pkg-config
   ]
