From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] privoxy: 3.0.34 -> 4.0.0
Date: Wed, 31 Dec 2025 15:54:09 +0000
Message-ID: <475640.patch.c3967d78ad3b@nixpkgs.nixlore.dev>
In-Reply-To: <475640@nixpkgs.nixlore.dev>
References: <475640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475640/commits/c3967d78ad3b22669a45a89de296ccdbd4c2ba55
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Privoxy 3.0.34 fails with the GCC update
(https://github.com/NixOS/nixpkgs/pull/471587).

Privoxy 4.0.0 seems to build and work fine.

See https://github.com/NixOS/nixpkgs/issues/475479
---
 pkgs/tools/networking/privoxy/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/networking/privoxy/default.nix b/pkgs/tools/networking/privoxy/default.nix
index 4ce3c3892425..646eef378047 100644
--- a/pkgs/tools/networking/privoxy/default.nix
+++ b/pkgs/tools/networking/privoxy/default.nix
@@ -16,22 +16,13 @@
 stdenv.mkDerivation rec {
 
   pname = "privoxy";
-  version = "3.0.34";
+  version = "4.0.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/ijbswa/Sources/${version}%20%28stable%29/${pname}-${version}-stable-src.tar.gz";
-    sha256 = "sha256-5sy8oWVvTmFrRlf4UU4zpw9ml+nXKUNWV3g5Mio8XSw=";
+    sha256 = "sha256-wI4roASTBwF7+dimPdKg37lqoM3rNK4Ad3bmPrpiom8=";
   };
 
-  # Patch to fix socks4 and socks4a support under glibc's source fortification
-  # (enabled by default since glibc 2.38-0)
-  patches = [
-    (fetchpatch {
-      url = "https://www.privoxy.org/gitweb/?p=privoxy.git;a=commitdiff_plain;h=19d7684ca10f6c1279568aa19e9a9da2276851f1";
-      sha256 = "sha256-bCb0RUVrWeGfqZYFHXDEEx+76xiNyVqehtLvk9C1j+4=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     w3m
