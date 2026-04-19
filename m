From: "FlameFlag" <git@ps1.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] a52dec: fix Darwin build by setting `-std=gnu17`
Date: Sun, 19 Apr 2026 16:33:47 +0000
Message-ID: <511487.patch.505bc7d4419f@nixpkgs.nixlore.dev>
In-Reply-To: <511487@nixpkgs.nixlore.dev>
References: <511487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511487/commits/505bc7d4419f94a8f5437e60bee8d83bcf14ba80
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: https://github.com/NixOS/nixpkgs/issues/511329
---
 pkgs/by-name/a5/a52dec/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/a5/a52dec/package.nix b/pkgs/by-name/a5/a52dec/package.nix
index d428b36d1785..1cd69b032794 100644
--- a/pkgs/by-name/a5/a52dec/package.nix
+++ b/pkgs/by-name/a5/a52dec/package.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-shared"
     # Define inline as __attribute__ ((__always_inline__))
     "ac_cv_c_inline=yes"
+    # C23 (Clang default w/ autoconf 2.73) rejects K&R-style declarations
+    "CFLAGS=-std=gnu17"
   ];
 
   makeFlags = [ "AR=${stdenv.cc.targetPrefix}ar" ];
