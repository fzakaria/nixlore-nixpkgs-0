From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shapelib: fix CVE-2026-133217
Date: Sat, 28 Nov 2026 17:56:45 +0000
Message-ID: <594658.patch.5f933debfa65@nixpkgs.nixlore.dev>
In-Reply-To: <594658@nixpkgs.nixlore.dev>
References: <594658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594658/commits/5f933debfa65135e3dfb2f415b3299c2a73993e0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference #591295

(cherry picked from commit ab58a88e6afd79c88cc8dd000b5e1afad7a277e1)
---
 pkgs/by-name/sh/shapelib/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sh/shapelib/package.nix b/pkgs/by-name/sh/shapelib/package.nix
index b5b959683dbf..707d131c67e6 100644
--- a/pkgs/by-name/sh/shapelib/package.nix
+++ b/pkgs/by-name/sh/shapelib/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchpatch,
   stdenv,
   fetchurl,
   pkgConfigCheckHook,
@@ -17,6 +18,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-P/Xq0Yym0v4knw6As2HhrWeCFlEVJo7UpYx4CmDB4Os=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-133217.patch";
+      url = "https://github.com/OSGeo/shapelib/commit/f79050a900d2a05529501b2b714b8f89067db071.patch";
+      hash = "sha256-0RJJsXMB8G8yi8arti9JNiVmGh/nIPWRdKU7JjFgbXY=";
+    })
+  ];
+
   doCheck = true;
   preCheck = ''
     patchShebangs tests contrib/tests
