From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] typst: Use configurable namespaces in the env builder
Date: Wed, 17 Dec 2025 20:35:15 +0000
Message-ID: <471798.patch.32a7ef0c4a03@nixpkgs.nixlore.dev>
In-Reply-To: <471798@nixpkgs.nixlore.dev>
References: <471798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471798/commits/32a7ef0c4a0366ea7773946e6f329aeaf298b57e
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typst/wrapper.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ty/typst/wrapper.nix b/pkgs/by-name/ty/typst/wrapper.nix
index 444c5d8457b4..6fbab0091278 100644
--- a/pkgs/by-name/ty/typst/wrapper.nix
+++ b/pkgs/by-name/ty/typst/wrapper.nix
@@ -31,7 +31,11 @@ lib.extendMkDerivation {
       paths = [ typst ] ++ lib.concatMap (p: [ p ] ++ p.propagatedBuildInputs) selectedPkgs;
 
       pathsToLink = [
+        # The packages
         "/lib/typst-packages"
+        # The Typst executable & completions
+        "/bin"
+        "/share"
       ];
 
       derivationArgs = {
@@ -41,16 +45,8 @@ lib.extendMkDerivation {
       };
 
       postBuild = ''
-        export TYPST_LIB_DIR="$out/lib/typst/packages"
-        mkdir -p $TYPST_LIB_DIR
-
-        mv $out/lib/typst-packages $TYPST_LIB_DIR/preview
-
-        cp -r ${typst}/share $out/share
-        mkdir -p $out/bin
-
-        makeWrapper "${lib.getExe typst}" "$out/bin/typst" \
-          --set TYPST_PACKAGE_CACHE_PATH "$TYPST_LIB_DIR" \
+        wrapProgram "$out/bin/typst" \
+          --set-default TYPST_PACKAGE_CACHE_PATH "$out/lib/typst-packages" \
           --set-default TYPST_FONT_PATHS "$(IFS=":"; echo "''${typstWrapperArgs[*]}")" \
           --add-flags "''${typstWrapperArgs[*]}"
       '';
