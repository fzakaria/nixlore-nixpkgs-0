From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osquery: move to finalAttrs
Date: Sun, 29 Mar 2026 19:01:45 +0000
Message-ID: <504780.patch.3cf1db26eace@nixpkgs.nixlore.dev>
In-Reply-To: <504780@nixpkgs.nixlore.dev>
References: <504780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504780/commits/3cf1db26eace85469083f6bfa4860830a5ce260e
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osquery/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/os/osquery/package.nix b/pkgs/by-name/os/osquery/package.nix
index 2fbbcf44b880..b219f13c2907 100644
--- a/pkgs/by-name/os/osquery/package.nix
+++ b/pkgs/by-name/os/osquery/package.nix
@@ -35,7 +35,7 @@ let
 
 in
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
 
   pname = "osquery";
 
@@ -68,7 +68,7 @@ stdenvNoCC.mkDerivation rec {
     cmake .. \
       -DCMAKE_INSTALL_PREFIX=$out \
       -DOSQUERY_TOOLCHAIN_SYSROOT=${toolchain} \
-      -DOSQUERY_VERSION=${version} \
+      -DOSQUERY_VERSION=${finalAttrs.version} \
       -DCMAKE_PREFIX_PATH=${toolchain}/usr/lib/cmake \
       -DCMAKE_LIBRARY_PATH=${toolchain}/usr/lib \
       -DOSQUERY_OPENSSL_ARCHIVE_PATH=${opensslSrc} \
@@ -107,4 +107,4 @@ stdenvNoCC.mkDerivation rec {
       lesuisse
     ];
   };
-}
+})
