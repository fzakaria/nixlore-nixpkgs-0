From: "moonpiedumplings" <jeff.fonseca777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] quarto: fix #519484, although crashes happen when interacting with a differing cache version
Date: Mon, 18 May 2026 20:41:54 +0000
Message-ID: <521713.patch.46dfe7037635@nixpkgs.nixlore.dev>
In-Reply-To: <521713@nixpkgs.nixlore.dev>
References: <521713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521713/commits/46dfe703763577b0a815f8d41232a60cdf75a64e
X-GitHub-Login: moonpiedumplings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quarto/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
index dc9e2a32dfe9..c948a1d1dd92 100644
--- a/pkgs/by-name/qu/quarto/package.nix
+++ b/pkgs/by-name/qu/quarto/package.nix
@@ -69,6 +69,19 @@ stdenv.mkDerivation (finalAttrs: {
       ) "--set-default RETICULATE_PYTHON ${pythonWithPackages.interpreter}"}
   '';
 
+  # This patches quarto to be compatible with pandoc <3.8
+  # When pandoc updates, this fix will not be needed, and will probably break
+  postFixup = ''
+    substituteInPlace $out/bin/quarto.js \
+      --replace-fail 'kSyntaxHighlighting = "syntax-highlighting"' 'kSyntaxHighlighting = "highlight-style"' \
+      --replace-fail '"--syntax-highlighting"' '"--highlight-style"'
+    substituteInPlace $out/share/filters/modules/jog.lua \
+      --replace-fail "elseif tp == 'pandoc TableHead' or tp == 'pandoc TableFoot' or" "elseif tp == 'pandoc TableBody' or tp == 'TableBody' then
+          element.head = jogger(element.head)
+          element.body = jogger(element.body)
+        elseif tp == 'pandoc TableHead' or tp == 'pandoc TableFoot' or"
+  '';
+
   installPhase = ''
     runHook preInstall
 
@@ -80,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir bin/tools/x86_64
 
     ln -s ${lib.getExe pandoc} bin/tools/x86_64/pandoc
-    ln -s ${lib.makeBinPath [ pandoc ]}/pandoc bin/tools/aarch64/pandoc
+    ln -s ${lib.getExe pandoc} bin/tools/aarch64/pandoc
 
 
     mv bin/* $out/bin
