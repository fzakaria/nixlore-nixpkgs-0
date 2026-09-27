From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcap: fix license
Date: Sun, 27 Sep 2026 19:46:07 +0000
Message-ID: <567615.patch.d6f5f1df2cfb@nixpkgs.nixlore.dev>
In-Reply-To: <567615@nixpkgs.nixlore.dev>
References: <567615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567615/commits/d6f5f1df2cfb68f8a7e9b00a307574bd2494921b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see upstream website, they specifically say:

> The SPDX-License-Identifier for libcap, libpsx, the cap and psx
> Go packages are all the same: "BSD-3-Clause OR GPL-2.0-only".
> Note, pam_cap.so has its own license.
---
 pkgs/by-name/li/libcap/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcap/package.nix b/pkgs/by-name/li/libcap/package.nix
index 190e4ee070af..4d8413308b70 100644
--- a/pkgs/by-name/li/libcap/package.nix
+++ b/pkgs/by-name/li/libcap/package.nix
@@ -130,7 +130,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library for working with POSIX capabilities";
     homepage = "https://sites.google.com/site/fullycapable";
     platforms = lib.platforms.linux;
-    license = lib.licenses.bsd3;
+    license = lib.licenses.OR [
+      lib.licenses.bsd3
+      lib.licenses.gpl2Only
+    ];
     pkgConfigModules = [
       "libcap"
       "libpsx"
