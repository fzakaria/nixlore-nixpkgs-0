From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnutls: patch security issues from 3.8.10
Date: Thu, 24 Jul 2025 18:01:06 +0000
Message-ID: <428121.patch.1e24967297f7@nixpkgs.nixlore.dev>
In-Reply-To: <428121@nixpkgs.nixlore.dev>
References: <428121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428121/commits/1e24967297f7a338af258f8d6f8f9a0f9e544b76
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mentioned in
https://lists.gnupg.org/pipermail/gnutls-help/2025-July/004883.html
---
 pkgs/development/libraries/gnutls/default.nix | 41 ++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
index 5c6c2bdb66e5..cd96fc110de6 100644
--- a/pkgs/development/libraries/gnutls/default.nix
+++ b/pkgs/development/libraries/gnutls/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   zlib,
   libtasn1,
   nettle,
@@ -82,7 +83,45 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./nix-ssl-cert-file.patch
-  ];
+  ]
+  ++ (
+    let
+      fp =
+        name: commit: sha256:
+        fetchpatch {
+          name = "${name}.patch";
+          url = "https://gitlab.com/gnutls/gnutls/-/commit/${commit}.diff";
+          hash = "sha256-${sha256}";
+          excludes = [
+            "NEWS"
+            ".gitignore"
+            "tests/cert-tests/*"
+            "tests/Makefile.am"
+          ];
+        };
+    in
+    [
+      # This list is almost all of git log 3.8.10^..3.8.10
+      (fp "CVE-2025-32989" "8e5ca951257202089246fa37e93a99d210ee5ca2"
+        "I3q8+WyFohVrnWkQn1v2kUfc1NCIrAK/pceIhyddJ7w="
+      )
+      (fp "oss-fuzz-42513990" "208c6478d5c20b9d8a9f0a293e3808aa16ee091f"
+        "Dw3ib8wgw9dxneG8Iv19agxAytfr4JcuHrwxXyGdW7Q="
+      )
+      (fp "oss-fuzz-42536706" "61c0505634a6faacf9fa0723843408aa0d3fb90a"
+        "0la9GZhP2ol7KmKzi/sk9hslC8YcUe8cFJCqYqx44bY="
+      )
+      (fp "CVE-2025-32988" "608829769cbc247679ffe98841109fc73875e573"
+        "Tr0vatliZ0OuMc6KFSHacTwLRYteI54SR7/RtUD5Cb0="
+      )
+      (fp "CVE-2025-32990" "408bed40c36a4cc98f0c94a818f682810f731f32"
+        "Bpt1HcaIdcpqaeDvwZfNq73X1eNisI0Avu18ach7wdY="
+      )
+      (fp "CVE-2025-6395" "23135619773e6ec087ff2abc65405bd4d5676bad"
+        "xBk8bi2memjhFO0mgvTKid695YHRkHDiYXm48Uzqp8E="
+      )
+    ]
+  );
 
   # Skip some tests:
   #  - pkg-config: building against the result won't work before installing (3.5.11)
