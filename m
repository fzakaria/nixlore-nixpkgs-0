From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steghide: fix build on darwin
Date: Wed, 11 Nov 2026 20:20:27 +0000
Message-ID: <586888.patch.3156d797dec5@nixpkgs.nixlore.dev>
In-Reply-To: <586888@nixpkgs.nixlore.dev>
References: <586888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586888/commits/3156d797dec5c17a77b1974f2f5273811a7dbf54
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Autoconf 2.73 prefers C23. Under C23, configure's libintl check fails
(it declares `_nl_expand_alias ()` and calls it with an argument), so
on non-glibc platforms the bundled intl/ is built, which uses old-style
function definitions that clang rejects. Building it with C17 is not
enough either: intl/VERSION shadows libc++'s <version> header on
case-insensitive filesystems.

Use the external libintl and build C code with -std=gnu17 so that
configure can detect it. On glibc, libintl is null and gettext from
libc is used as before.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/st/steghide/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/st/steghide/package.nix b/pkgs/by-name/st/steghide/package.nix
index 526924e50749..334bdabceef8 100644
--- a/pkgs/by-name/st/steghide/package.nix
+++ b/pkgs/by-name/st/steghide/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromCodeberg,
   autoreconfHook,
+  libintl,
   libjpeg,
   libmcrypt,
   libmhash,
@@ -28,12 +29,16 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    libintl
     libjpeg
     libmcrypt
     libmhash
     zlib
   ];
 
+  # the bundled intl/ and configure's libintl check use pre-C23 syntax
+  configureFlags = [ "CFLAGS=-std=gnu17" ];
+
   postPatch = ''
     cd src
   '';
