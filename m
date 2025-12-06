From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] libpng: 1.6.50 -> 1.6.51
Date: Sat, 06 Dec 2025 00:06:00 +0000
Message-ID: <468267.patch.5b6c34054159@nixpkgs.nixlore.dev>
In-Reply-To: <468267@nixpkgs.nixlore.dev>
References: <468267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468267/commits/5b6c34054159fb5d63fb5c8c67baf1e0b438b1c4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a security release and the APNG patch applies as is without
modification from 1.6.50

Link: https://www.openwall.com/lists/oss-security/2025/11/22/1
Fixes: CVE-2025-64505, CVE-2025-64506, CVE-2025-64720, CVE-2025-65018
(cherry picked from commit 2a692fcc8236ff07268d909f89f14d47d5618588)
---
 pkgs/development/libraries/libpng/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libpng/default.nix b/pkgs/development/libraries/libpng/default.nix
index f7e71d872ca0..d0a5b5d6a83c 100644
--- a/pkgs/development/libraries/libpng/default.nix
+++ b/pkgs/development/libraries/libpng/default.nix
@@ -20,11 +20,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libpng" + whenPatched "-apng";
-  version = "1.6.50";
+  version = "1.6.51";
 
   src = fetchurl {
     url = "mirror://sourceforge/libpng/libpng-${finalAttrs.version}.tar.xz";
-    hash = "sha256-TfOWUYYgp6o2UUQ+h9Gyhi5OiMrRNai5NCPgFwYjIwc=";
+    hash = "sha256-oFCoktO0p7sBDDqVxzAeSWVtcqZPH8cJqQuK3tGSvtI=";
   };
   postPatch =
     whenPatched "gunzip < ${patch_src} | patch -Np1"
