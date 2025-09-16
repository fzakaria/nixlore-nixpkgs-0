From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] levmar: fix on darwin
Date: Tue, 16 Sep 2025 10:39:39 +0000
Message-ID: <443392.patch.48a2a0db29c5@nixpkgs.nixlore.dev>
In-Reply-To: <443392@nixpkgs.nixlore.dev>
References: <443392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443392/commits/48a2a0db29c561ac35c9688264a5ad0cab98bb72
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/levmar/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/le/levmar/package.nix b/pkgs/by-name/le/levmar/package.nix
index 0212cae30f62..56421432aec3 100644
--- a/pkgs/by-name/le/levmar/package.nix
+++ b/pkgs/by-name/le/levmar/package.nix
@@ -17,6 +17,12 @@ stdenv.mkDerivation rec {
     substituteInPlace levmar.h --replace "define HAVE_LAPACK" "undef HAVE_LAPACK"
     sed -i 's/LAPACKLIBS=.*/LAPACKLIBS=/' Makefile
     substituteInPlace Makefile --replace "gcc" "${stdenv.cc.targetPrefix}cc"
+  ''
+  # ref. https://github.com/alemuntoni/levmar/commit/7524578ad6703f8f6516e4d2885b8524e1bb26fa
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace compiler.h --replace-fail \
+      "#define LM_FINITE finite // ICC, GCC" \
+      "#define LM_FINITE isfinite // ICC, GCC"
   '';
 
   installPhase = ''
