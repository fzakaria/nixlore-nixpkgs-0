From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcalc: fix parallel build
Date: Thu, 12 Nov 2026 20:45:28 +0000
Message-ID: <587367.patch.79aa6ad6b407@nixpkgs.nixlore.dev>
In-Reply-To: <587367@nixpkgs.nixlore.dev>
References: <587367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587367/commits/79aa6ad6b407528aa13c3d6ab8929c3a831aec4f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/pc/pcalc/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pc/pcalc/package.nix b/pkgs/by-name/pc/pcalc/package.nix
index a895def916b0..6e07e02b7500 100644
--- a/pkgs/by-name/pc/pcalc/package.nix
+++ b/pkgs/by-name/pc/pcalc/package.nix
@@ -17,6 +17,11 @@ stdenv.mkDerivation {
     sha256 = "sha256-m4xdsEJGKxLgp/d5ipxQ+cKG3z7rlvpPL6hELnDu6Hk=";
   };
 
+  # bison generates pcalc.h together with pcalc.c, but the Makefile doesn't say which objects need it
+  postPatch = ''
+    echo 'symbol.o pcalcl.o: pcalc.c' >> Makefile
+  '';
+
   # Since C23, coercing functions with different parameter lists to a function pointer with no
   # parameter specified triggers a hard error: `symbol.c:92:22: error: initialization of
   # 'int (*)(void)' from incompatible pointer type 'int (*)(double)' [-Wincompatible-pointer-types]`
