From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ranger: preConfigure -> postPatch, rearrange a little
Date: Sat, 29 Nov 2025 11:31:03 +0000
Message-ID: <466236.patch.3be9ae543320@nixpkgs.nixlore.dev>
In-Reply-To: <466236@nixpkgs.nixlore.dev>
References: <466236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466236/commits/3be9ae5433207dc22d82ceb4225d50890b2c245a
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ranger/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index c78eed9d0e3c..f6b6b89f7bdd 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -60,12 +60,7 @@ python3Packages.buildPythonApplication {
     ))
   ];
 
-  preConfigure = ''
-    ${lib.optionalString (highlight != null) ''
-      sed -i -e 's|^\s*highlight\b|${highlight}/bin/highlight|' \
-        ranger/data/scope.sh
-    ''}
-
+  postPatch = ''
     substituteInPlace ranger/__init__.py \
       --replace "DEFAULT_PAGER = 'less'" "DEFAULT_PAGER = '${lib.getBin less}/bin/less'"
 
@@ -74,6 +69,10 @@ python3Packages.buildPythonApplication {
       --replace /usr/share $out/share \
       --replace "#set preview_script ~/.config/ranger/scope.sh" "set preview_script $out/share/doc/ranger/config/scope.sh"
   ''
+  + lib.optionalString (highlight != null) ''
+    sed -i -e 's|^\s*highlight\b|${highlight}/bin/highlight|' \
+      ranger/data/scope.sh
+  ''
   + lib.optionalString imagePreviewSupport ''
     substituteInPlace ranger/ext/img_display.py \
       --replace /usr/lib/w3m ${w3m}/libexec/w3m
