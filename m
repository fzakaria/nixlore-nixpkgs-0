From: "Artur Sannikov" <git-sign@asannikov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raxml: fix build with gcc15
Date: Thu, 26 Mar 2026 09:32:56 +0000
Message-ID: <503688.patch.f3e3433a513f@nixpkgs.nixlore.dev>
In-Reply-To: <503688@nixpkgs.nixlore.dev>
References: <503688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503688/commits/f3e3433a513f342215653b47d527bcaa309da70c
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raxml/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ra/raxml/package.nix b/pkgs/by-name/ra/raxml/package.nix
index 7527e858d3dd..8343082baa34 100644
--- a/pkgs/by-name/ra/raxml/package.nix
+++ b/pkgs/by-name/ra/raxml/package.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
         make -f Makefile.SSE3.PTHREADS.gcc
       '';
 
+  # Fix build with gcc15 (-std=gnu23)
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu17";
+
   installPhase =
     if useMpi then
       ''
