From: "Harry Maclean" <harry@hmac.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdecl: use cc from configure step
Date: Sat, 14 Nov 2026 15:43:07 +0000
Message-ID: <588242.patch.1472b79dd78c@nixpkgs.nixlore.dev>
In-Reply-To: <588242@nixpkgs.nixlore.dev>
References: <588242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588242/commits/1472b79dd78c6a2661a69c5dcb79fd25fc9c2fe7
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using just cc means we drop any flags added by configure. In this case,
we need -std=gnu23 in order for the unreachable() macro to be defined.

The original change that added this line said it was for x86_64-darwin,
which is no longer supported by nixpkgs.
---
 pkgs/by-name/cd/cdecl/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/cd/cdecl/package.nix b/pkgs/by-name/cd/cdecl/package.nix
index 0ea3650205cb..04296ccc33f4 100644
--- a/pkgs/by-name/cd/cdecl/package.nix
+++ b/pkgs/by-name/cd/cdecl/package.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
     "PREFIX=${placeholder "out"}"
     "BINDIR=${placeholder "out"}/bin"
     "MANDIR=${placeholder "out"}/man1"
