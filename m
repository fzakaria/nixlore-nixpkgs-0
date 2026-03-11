From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heaptrack: add rustc-demangle optional dependency
Date: Wed, 11 Mar 2026 23:38:24 +0000
Message-ID: <499085.patch.1c66a4557612@nixpkgs.nixlore.dev>
In-Reply-To: <499085@nixpkgs.nixlore.dev>
References: <499085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499085/commits/1c66a45576120c477efc3717269a6a0e6e9ca9f6
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will add support for demangling of Rust symbols, which is an
optional dependency and compiled in if found during build time.

The only other optional demangler dependency is d_demangler, which is
not packaged in nixpkgs.
---
 pkgs/by-name/he/heaptrack/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/he/heaptrack/package.nix b/pkgs/by-name/he/heaptrack/package.nix
index e1b45533a019..137654b0d993 100644
--- a/pkgs/by-name/he/heaptrack/package.nix
+++ b/pkgs/by-name/he/heaptrack/package.nix
@@ -8,6 +8,7 @@
   boost,
   libunwind,
   elfutils,
+  rustc-demangle,
   sparsehash,
   zstd,
   kdePackages,
@@ -41,6 +42,7 @@ stdenv.mkDerivation {
     zlib
     boost
     libunwind
+    rustc-demangle
     sparsehash
     zstd
   ]
