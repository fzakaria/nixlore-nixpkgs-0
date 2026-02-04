From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libutempter: Fix static build
Date: Wed, 04 Feb 2026 17:25:05 +0000
Message-ID: <486982.patch.2ddb689d3647@nixpkgs.nixlore.dev>
In-Reply-To: <486982@nixpkgs.nixlore.dev>
References: <486982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486982/commits/2ddb689d3647a44660e27c6a091ccf4951c38b04
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libutempter/package.nix | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libutempter/package.nix b/pkgs/by-name/li/libutempter/package.nix
index 151728e2f442..b549bf3a166b 100644
--- a/pkgs/by-name/li/libutempter/package.nix
+++ b/pkgs/by-name/li/libutempter/package.nix
@@ -24,12 +24,25 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Makefile --replace 2711 0711
   '';
 
-  makeFlags = [
-    "libdir=\${out}/lib"
-    "libexecdir=\${out}/lib"
-    "includedir=\${out}/include"
-    "mandir=\${out}/share/man"
-  ];
+  makeFlags =
+    lib.optionals stdenv.hostPlatform.isStatic [
+      "utempter"
+      "libutempter.a"
+    ]
+    ++ [
+      "libdir=\${out}/lib"
+      "libexecdir=\${out}/lib"
+      "includedir=\${out}/include"
+      "mandir=\${out}/share/man"
+    ];
+
+  preInstall = lib.optionalString stdenv.hostPlatform.isStatic ''
+    touch libutempter.so
+  '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isStatic ''
+    rm -v $out/lib/libutempter.so*
+  '';
 
   meta = {
     homepage = "https://github.com/altlinux/libutempter";
