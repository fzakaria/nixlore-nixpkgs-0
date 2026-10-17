From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser: stop exporting glibc through LD_LIBRARY_PATH
Date: Sat, 17 Oct 2026 23:32:50 +0000
Message-ID: <575438.patch.2e36ea5817f6@nixpkgs.nixlore.dev>
In-Reply-To: <575438@nixpkgs.nixlore.dev>
References: <575438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575438/commits/2e36ea5817f6fc6cf625e6fb512d6206252baae9
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libPath exports stdenv.cc.libc to the browser and its children. A child
using another glibc's interpreter can then load an incompatible libc:
the system sed fails with __pointer_chk_guard, version GLIBC_PRIVATE,
when given this wrapper's path on a glibc 2.42 host.

The entry was added in f84125c3b112 for runtime purity. The current
patched interpreter already searches its own glibc directory and an
in-store ld.so.cache. A headless strace comparison found no additional
accesses outside the store without the entry, and the sed control works.
Remove the inherited override while retaining the patched interpreter.
---
 pkgs/by-name/to/tor-browser/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 8bc8f9d74f06..4b42cc68a20b 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -87,7 +87,6 @@ let
       pango
       pciutils
       stdenv.cc.cc
-      stdenv.cc.libc
       zlib
     ]
     ++ lib.optionals libnotifySupport [ libnotify ]
