From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dl-librescore: Use patch instead of replacing package-lock.json
Date: Fri, 17 Oct 2025 08:23:01 +0000
Message-ID: <452860.patch.3eb61d8a8ae1@nixpkgs.nixlore.dev>
In-Reply-To: <452860@nixpkgs.nixlore.dev>
References: <452860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452860/commits/3eb61d8a8ae141b0adf38fc287c325b2ef9dbb8f
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dl-librescore/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/dl/dl-librescore/package.nix b/pkgs/by-name/dl/dl-librescore/package.nix
index 2a6ac9b87131..d842fbc73bdd 100644
--- a/pkgs/by-name/dl/dl-librescore/package.nix
+++ b/pkgs/by-name/dl/dl-librescore/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
+  fetchpatch,
   python3,
   cctools,
 }:
@@ -18,14 +19,16 @@ buildNpmPackage rec {
     hash = "sha256-DwDlGTFdqAAsEWrhnieuaeYQ0N8COB/7b49xPJackJQ=";
   };
 
-  npmDepsHash = "sha256-5Uc83VdqMwQaTSmzwpBh7x4IKoVPd9MYDXkDvR1fz6Q=";
+  npmDepsHash = "sha256-JLB/+arhAzRj49m4kDCasDXEhVIBygSZ9kHI2npJf3s=";
 
-  # see https://github.com/LibreScore/dl-librescore/pull/32
-  # TODO can be removed with next update
-  postPatch = ''
-    substituteInPlace package-lock.json \
-      --replace 50c7a1508cd9358757c30794e14ba777e6faa8aa b4cb32eb1734a2f73ba2d92743647b1a91c0e2a8
-  '';
+  patches = [
+    # https://github.com/LibreScore/dl-librescore/pull/144
+    (fetchpatch {
+      name = "update-pdfkit.patch";
+      url = "https://github.com/LibreScore/dl-librescore/commit/3694697d2d3f3f59ca32ee962999b3dd22c81de7.patch";
+      hash = "sha256-ikEJNwKMDWpWBQnS3ur76vZqF+zRI6D5d0AyLDdreJY=";
+    })
+  ];
 
   makeCacheWritable = true;
 
