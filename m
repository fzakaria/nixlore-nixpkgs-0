From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostscript: remove applied 32-bit patch
Date: Wed, 20 May 2026 03:20:18 +0000
Message-ID: <522136.patch.786f097a67b6@nixpkgs.nixlore.dev>
In-Reply-To: <522136@nixpkgs.nixlore.dev>
References: <522136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522136/commits/786f097a67b63efffa3c3269194621fe71e1d598
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch has been upstreamed and must be dropped
---
 pkgs/by-name/gh/ghostscript/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/gh/ghostscript/package.nix b/pkgs/by-name/gh/ghostscript/package.nix
index 12ea703533fa..36b9ced6f56b 100644
--- a/pkgs/by-name/gh/ghostscript/package.nix
+++ b/pkgs/by-name/gh/ghostscript/package.nix
@@ -85,13 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://salsa.debian.org/debian/ghostscript/-/raw/01e895fea033cc35054d1b68010de9818fa4a8fc/debian/patches/2010_add_build_timestamp_setting.patch";
       hash = "sha256-XTKkFKzMR2QpcS1YqoxzJnyuGk/l/Y2jdevsmbMtCXA=";
     })
-  ]
-  ++ lib.optionals stdenv.hostPlatform.is32bit [
-    # 32 bit compat. conditional as to not cause rebuilds
-    (fetchpatch2 {
-      url = "https://github.com/ArtifexSoftware/ghostpdl/commit/3c0be6e4fcffa63e4a5a1b0aec057cebc4d2562f.patch?full_index=1";
-      hash = "sha256-NrL4lI19x+OHaSIwV93Op/I9k2MWXxSWgbkwSGU7R6A=";
-    })
   ];
 
   outputs = [
