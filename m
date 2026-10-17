From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-browser: stop exporting glibc through LD_LIBRARY_PATH
Date: Sat, 17 Oct 2026 23:32:53 +0000
Message-ID: <575439.patch.e3ae85c8821d@nixpkgs.nixlore.dev>
In-Reply-To: <575439@nixpkgs.nixlore.dev>
References: <575439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575439/commits/e3ae85c8821d34ad3707e3af050aa4d763344aa9
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libPath exports stdenv.cc.libc to the browser and its children. A child
using another glibc's interpreter can then load an incompatible libc:
the system sed fails with __pointer_chk_guard, version GLIBC_PRIVATE,
when given this wrapper's path on a glibc 2.42 host.

The entry came from tor-browser's runtime-purity changes. The current
patched interpreter already searches its own glibc directory and an
in-store ld.so.cache. A headless strace comparison found no additional
accesses outside the store without the entry, and the sed control works.
Remove the inherited override while retaining the patched interpreter.
---
 pkgs/by-name/mu/mullvad-browser/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index 43e3bc33fc79..7caac256a06d 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -82,7 +82,6 @@ let
       pango
       pciutils
       stdenv.cc.cc
-      stdenv.cc.libc
       zlib
     ]
     ++ lib.optionals libnotifySupport [ libnotify ]
