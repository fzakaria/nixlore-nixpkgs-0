From: "FazalAAli" <fazal.ali.contact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] surfshark: make bin path inline
Date: Wed, 11 Mar 2026 00:14:24 +0000
Message-ID: <498676.patch.69bfb6287bf6@nixpkgs.nixlore.dev>
In-Reply-To: <498676@nixpkgs.nixlore.dev>
References: <498676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498676/commits/69bfb6287bf671326d2418f8cd021fb412d94840
X-GitHub-Login: FazalAAli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surfshark/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/su/surfshark/package.nix b/pkgs/by-name/su/surfshark/package.nix
index 101eae50e5e0..2ae6ddae8cca 100644
--- a/pkgs/by-name/su/surfshark/package.nix
+++ b/pkgs/by-name/su/surfshark/package.nix
@@ -66,12 +66,6 @@ let
   ];
 
   libPath = lib.makeLibraryPath (deps ++ [ (lib.getLib systemd) ]);
-  binPath = lib.makeBinPath [
-    coreutils
-    procps
-    which
-    iputils
-  ];
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "surfshark";
@@ -136,7 +130,14 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeBinaryWrapper $out/share/surfshark/surfshark $out/bin/surfshark \
       --add-flags "--no-sandbox" \
-      --prefix PATH : ${binPath} \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          procps
+          which
+          iputils
+        ]
+      } \
       --prefix LD_LIBRARY_PATH : ${libPath}
 
     runHook postInstall
