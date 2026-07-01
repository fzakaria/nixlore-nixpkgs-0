From: "Sam Pointon" <sampointon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wasilibc: re-enable hardening options
Date: Wed, 01 Jul 2026 13:29:37 +0000
Message-ID: <537425.patch.37bc783497a8@nixpkgs.nixlore.dev>
In-Reply-To: <537425@nixpkgs.nixlore.dev>
References: <537425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537425/commits/37bc783497a811bae3f6cd524a76adff0735ed8d
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were disabled in https://github.com/NixOS/nixpkgs/pull/455043,
but, with the wasilibc bump, are no longer needed to build libcxx.
---
 pkgs/by-name/wa/wasilibc/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/wa/wasilibc/package.nix b/pkgs/by-name/wa/wasilibc/package.nix
index a33bdb040e25..a9dcd85aed88 100644
--- a/pkgs/by-name/wa/wasilibc/package.nix
+++ b/pkgs/by-name/wa/wasilibc/package.nix
@@ -40,12 +40,6 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
     wkg
   ];
 
-  # These flags break pkgsCross.wasi32.llvmPackages.libcxx
-  hardeningDisable = [
-    "libcxxhardeningfast"
-    "libcxxhardeningextensive"
-  ];
-
   outputs = [
     "out"
     "dev"
