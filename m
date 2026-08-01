From: "Anton Tayanovskyy" <anton.tayanovskyy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: patch for doctest numeric tolerance
Date: Sat, 01 Aug 2026 20:12:06 +0000
Message-ID: <548190.patch.e7b0f88c94ef@nixpkgs.nixlore.dev>
In-Reply-To: <548190@nixpkgs.nixlore.dev>
References: <548190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548190/commits/e7b0f88c94ef6b89b78d4ea95dd4a659ec689f03
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mauricio Collares <mauricio@collares.org>
---
 pkgs/by-name/sa/sage/sage-src.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index f976e9e4c3c8..6acfd64676d1 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -100,6 +100,13 @@ stdenv.mkDerivation rec {
       url = "https://github.com/sagemath/sage/commit/24c9605a770b2419cd401bf6c8780bb4be923244.patch?full_index=1";
       hash = "sha256-68w2HWLR6mb13BWi5Fb6SfPAqPbdJrns0l5T6SoMqNI=";
     })
+
+    # https://github.com/sagemath/sage/pull/42612
+    (fetchpatch2 {
+      name = "relax-svd-doctest-tolerance.patch";
+      url = "https://github.com/sagemath/sage/commit/8f7b7299c985f74179555b2c7a0dad8a741bf879.patch?full_index=1";
+      hash = "sha256-9o0t5n3oWt/NmQTRlDsad5g8g7FhSYpAV62BMvY+w2Q=";
+    })
   ];
 
   # Patches needed because of package updates. We could just pin the versions of
