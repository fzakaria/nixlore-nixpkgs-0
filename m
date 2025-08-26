From: "Caleb Norton" <n0603919@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monaspace: 1.200 -> 1.301
Date: Tue, 26 Aug 2025 04:53:24 +0000
Message-ID: <437011.patch.9129cff9aa75@nixpkgs.nixlore.dev>
In-Reply-To: <437011@nixpkgs.nixlore.dev>
References: <437011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437011/commits/9129cff9aa7563c298ad653f177c4446c48ea2db
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monaspace/package.nix | 35 ++++++++++++++++++---------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mo/monaspace/package.nix b/pkgs/by-name/mo/monaspace/package.nix
index 2e04c1b59ea0..57b2f1a7a8cd 100644
--- a/pkgs/by-name/mo/monaspace/package.nix
+++ b/pkgs/by-name/mo/monaspace/package.nix
@@ -1,17 +1,18 @@
 {
   lib,
   stdenvNoCC,
-  fetchzip,
+  fetchFromGitHub,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "monaspace";
-  version = "1.200";
+  version = "1.301";
 
-  src = fetchzip {
-    url = "https://github.com/githubnext/monaspace/releases/download/v${finalAttrs.version}/monaspace-v${finalAttrs.version}.zip";
-    stripRoot = false;
-    hash = "sha256-j1xQYVxfTNDVuzCKvT5FbU29t8XsH4XqcZ477sjydts=";
+  src = fetchFromGitHub {
+    owner = "githubnext";
+    repo = "monaspace";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8tPwm92ZtaXL9qeDL+ay9PdXLUBBsspdk7/0U8VO0Tg=";
   };
 
   outputs = [
@@ -22,11 +23,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    pushd monaspace-v${finalAttrs.version}/fonts/
-    install -Dm644 frozen/*.ttf -t $out/share/fonts/truetype
-    install -Dm644 otf/*.otf -t $out/share/fonts/opentype
-    install -Dm644 variable/*.ttf -t $out/share/fonts/truetype
-    install -Dm644 webfonts/*.woff -t $woff/share/fonts/woff
+    pushd fonts
+
+    find "Frozen Fonts" -type f -name '*.ttf' \
+      -exec install -Dm644 {} -t $out/share/fonts/truetype \;
+    find "Static Fonts" -type f -name '*.otf' \
+      -exec install -Dm644 {} -t $out/share/fonts/opentype \;
+    find "Variable Fonts" -type f -name '*.ttf' \
+      -exec install -Dm644 {} -t $out/share/fonts/truetype \;
+
+    pushd "Web Fonts"
+
+    find "Static Web Fonts" -type f -name '*.woff' \
+      -exec install -Dm644 {} -t $woff/share/fonts/woff \;
+    find "Variable Web Fonts" -type f -name '*.woff' \
+      -exec install -Dm644 {} -t $woff/share/fonts/woff \;
+
+    popd
     popd
 
     runHook postInstall
