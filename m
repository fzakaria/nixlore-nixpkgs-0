From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] exiv2: enable large-file support on 32-bit
Date: Mon, 06 Jul 2026 15:25:10 +0000
Message-ID: <538986.patch.a118f3690b43@nixpkgs.nixlore.dev>
In-Reply-To: <538986@nixpkgs.nixlore.dev>
References: <538986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538986/commits/a118f3690b43660879848f1a8834af7b64e6bf3e
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exiv2 0.28.9 uses plain stat() and converts failures to SIZE_MAX. On
32-bit systems, high inode numbers can therefore surface as misleading
mmap ENOMEM or vector max_size errors.

Build with _FILE_OFFSET_BITS=64 so stat64 handles those inode numbers.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/by-name/ex/exiv2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ex/exiv2/package.nix b/pkgs/by-name/ex/exiv2/package.nix
index 3a21e9fca89f..25934c1a9605 100644
--- a/pkgs/by-name/ex/exiv2/package.nix
+++ b/pkgs/by-name/ex/exiv2/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.is32bit "-D_FILE_OFFSET_BITS=64";
+
   nativeBuildInputs = [
     cmake
     doxygen
