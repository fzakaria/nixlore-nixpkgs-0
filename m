From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pari: add withStatic switch
Date: Sat, 24 Oct 2026 20:03:23 +0000
Message-ID: <578481.patch.8a8b2eea4185@nixpkgs.nixlore.dev>
In-Reply-To: <578481@nixpkgs.nixlore.dev>
References: <578481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578481/commits/8a8b2eea4185f2344fc12f29d9f3a72b8a04bbfd
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pari/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pa/pari/package.nix b/pkgs/by-name/pa/pari/package.nix
index d09ccf6b536d..004430524d84 100644
--- a/pkgs/by-name/pa/pari/package.nix
+++ b/pkgs/by-name/pa/pari/package.nix
@@ -8,6 +8,7 @@
   perl,
   readline,
   texliveBasic,
+  withStatic ? false,
   withThread ? true,
 }:
 
@@ -59,6 +60,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildFlags = [ "all" ];
 
+  installTargets = [
+    "install"
+  ]
+  ++ lib.optional withStatic "install-lib-sta";
+
   meta = {
     homepage = "http://pari.math.u-bordeaux.fr";
     description = "Computer algebra system for high-performance number theory computations";
