From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayneko: fix build with GCC 14
Date: Thu, 19 Mar 2026 06:20:07 +0000
Message-ID: <501230.patch.0fe717eb342b@nixpkgs.nixlore.dev>
In-Reply-To: <501230@nixpkgs.nixlore.dev>
References: <501230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501230/commits/0fe717eb342bc7dc3070b58bfc0253ae84c1cb9b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 14 treats -Wincompatible-pointer-types as an error.
The upstream noop() stub has an unspecified parameter list,
which mismatches the Wayland listener callback signatures.
Upstream is inactive, so suppress the error for now.

Resolves #501211
---
 pkgs/by-name/wa/wayneko/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wayneko/package.nix b/pkgs/by-name/wa/wayneko/package.nix
index 07adf3e83a58..733438d2a442 100644
--- a/pkgs/by-name/wa/wayneko/package.nix
+++ b/pkgs/by-name/wa/wayneko/package.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation {
     hash = "sha256-2cbEcDK6WZPe4HvY1pxmZVyDAj617VP1l0Gn7uSlNaE=";
   };
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace-fail -Werror ""
