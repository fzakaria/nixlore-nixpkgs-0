From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminusdb: fix fetchCargoVendor path
Date: Tue, 24 Mar 2026 13:20:45 +0000
Message-ID: <503048.patch.a49dd3c60d78@nixpkgs.nixlore.dev>
In-Reply-To: <503048@nixpkgs.nixlore.dev>
References: <503048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503048/commits/a49dd3c60d784bbdea635dbbd50acd832533e7fe
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#387337 changed the directory layout of `cargoDeps` such that the
vendored dependencies are split by dependency source
(e.g., `source-git-0`, `source-git-1`, `source-registry-0`).
---
 pkgs/by-name/te/terminusdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terminusdb/package.nix b/pkgs/by-name/te/terminusdb/package.nix
index 0ad90475818a..535b866c13fb 100644
--- a/pkgs/by-name/te/terminusdb/package.nix
+++ b/pkgs/by-name/te/terminusdb/package.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Fix MAKEFLAGS order in vendored tikv-jemalloc-sys
     # TODO: remove when tikv-jemalloc-sys 0.6.2+ is released
     # equivalent to https://github.com/tikv/jemallocator/pull/152
-    substituteInPlace $cargoDepsCopy/tikv-jemalloc-sys-*/build.rs \
+    substituteInPlace $cargoDepsCopy/*/tikv-jemalloc-sys-*/build.rs \
       --replace-fail 'format!("{orig_makeflags} {makeflags}")' \
                      'format!("{makeflags} {orig_makeflags}")'
   '';
