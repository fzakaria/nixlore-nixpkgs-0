From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] nasty: move CFLAGS into env for structuredAttrs
Date: Thu, 19 Feb 2026 18:25:23 +0000
Message-ID: <492201.patch.f94d980b2ffe@nixpkgs.nixlore.dev>
In-Reply-To: <492201@nixpkgs.nixlore.dev>
References: <492201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492201/commits/f94d980b2ffe0b38dda13d0c68d5685b420d4b9c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nasty/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nasty/package.nix b/pkgs/by-name/na/nasty/package.nix
index d29c224af1ef..fcdfe5cceebe 100644
--- a/pkgs/by-name/na/nasty/package.nix
+++ b/pkgs/by-name/na/nasty/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # does not apply cleanly with patchPhase/fetchpatch
   # https://sources.debian.net/src/nasty/0.6-3/debian/patches/02_add_largefile_support.patch
-  CFLAGS = "-D_FILE_OFFSET_BITS=64";
+  env.CFLAGS = "-D_FILE_OFFSET_BITS=64";
 
   buildInputs = [ gpgme ];
 
