From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cvc4: fix build on darwin
Date: Sun, 24 Aug 2025 18:10:32 +0000
Message-ID: <436535.patch.562e8229f481@nixpkgs.nixlore.dev>
In-Reply-To: <436535@nixpkgs.nixlore.dev>
References: <436535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436535/commits/562e8229f4818af5a359b9e1154118b5ea21f759
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cv/cvc4/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/cv/cvc4/package.nix b/pkgs/by-name/cv/cvc4/package.nix
index 039ec5617dbc..8748d1e57926 100644
--- a/pkgs/by-name/cv/cvc4/package.nix
+++ b/pkgs/by-name/cv/cvc4/package.nix
@@ -61,6 +61,19 @@ stdenv.mkDerivation rec {
     ./cvc4-bash-patsub-replacement.patch
   ];
 
+  postPatch = ''
+        # Fix missing size_t declarations by adding after pragma once or include guards
+        sed -i '/#pragma once/a\
+    #include <cstddef>' src/expr/emptyset.h || sed -i '1i\
+    #include <cstddef>' src/expr/emptyset.h
+
+        sed -i '/#define CVC4__EXPR__EXPR_IOMANIP_H/a\
+    #include <cstddef>' src/expr/expr_iomanip.h
+
+        sed -i '/#define CVC4__UTIL__REGEXP_H/a\
+    #include <cstddef>' src/util/regexp.h
+  '';
+
   preConfigure = ''
     patchShebangs ./src/
   '';
