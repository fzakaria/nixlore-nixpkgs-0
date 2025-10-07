From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] superTuxKart: fix build against cmake 4
Date: Tue, 07 Oct 2025 05:12:38 +0000
Message-ID: <449358.patch.1cfa81335172@nixpkgs.nixlore.dev>
In-Reply-To: <449358@nixpkgs.nixlore.dev>
References: <449358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449358/commits/1cfa81335172fff5f06e6b06664ff261c332fce1
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superTuxKart/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/su/superTuxKart/package.nix b/pkgs/by-name/su/superTuxKart/package.nix
index 7d6763bde477..5b4cf6f8f577 100644
--- a/pkgs/by-name/su/superTuxKart/package.nix
+++ b/pkgs/by-name/su/superTuxKart/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchsvn,
+  fetchpatch,
   cmake,
   pkg-config,
   makeWrapper,
@@ -76,6 +77,20 @@ stdenv.mkDerivation rec {
     hash = "sha256-gqdaVvgNfCN40ZO/9y8+vTeIJPSq6udKxYZ/MAi4ZMM=";
   };
 
+  patches = [
+    # upstreamed patches required to build against cmake 4.0; remove with next release update.
+    (fetchpatch {
+      name = "Require-Cmake-3.6-or-higher";
+      url = "https://github.com/supertuxkart/stk-code/commit/7d4e8433c124c08c62f5335e2a884aeea71cf184.patch?full_index=1";
+      hash = "sha256-5q/Gf1I/maFPQ83NDIa7Sn6gtLfErwxP16fup4SZ+gc=";
+    })
+    (fetchpatch {
+      name = "Fixed-cmake-4.0-warnings";
+      url = "https://github.com/supertuxkart/stk-code/commit/184c80138faf5232c33ff99ffe7706e821be70c2.patch?full_index=1";
+      hash = "sha256-5zoDmKBRBC2rAUjgpmyc0ZCObGofjuImqk07Tr5K7Og=";
+    })
+  ];
+
   postPatch = ''
     # Deletes all bundled libs in stk-code/lib except those
     # That couldn't be replaced with system packages
