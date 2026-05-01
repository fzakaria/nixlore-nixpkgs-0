From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] terminal-notifier: cleanup
Date: Fri, 01 May 2026 02:57:04 +0000
Message-ID: <515280.patch.e6bc67413e56@nixpkgs.nixlore.dev>
In-Reply-To: <515280@nixpkgs.nixlore.dev>
References: <515280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515280/commits/e6bc67413e560af19a0c58c1edb4d6663d070ef5
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Sort params
- Prefer finalAttrs over rec
- Prefer SRI hash over sha256
- Prefer makeWrapper over ad-hoc shell script wrapper
- Run pre and postInstall hooks
- Add meta.description
- Misc. formatting and syntax
---
 pkgs/by-name/te/terminal-notifier/package.nix | 37 ++++++++++---------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index 7f763b50610f..c121b7d10033 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -1,40 +1,43 @@
 {
-  stdenv,
-  runtimeShell,
-  lib,
   fetchzip,
+  lib,
+  makeBinaryWrapper,
+  stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "terminal-notifier";
-
   version = "2.0.0";
 
   src = fetchzip {
-    url = "https://github.com/alloy/terminal-notifier/releases/download/${version}/terminal-notifier-${version}.zip";
-    sha256 = "0gi54v92hi1fkryxlz3k5s5d8h0s66cc57ds0vbm1m1qk3z4xhb0";
+    url = "https://github.com/alloy/terminal-notifier/releases/download/${finalAttrs.version}/terminal-notifier-${finalAttrs.version}.zip";
+    hash = "sha256-YMFO/pg41FDXBrqdwpgxGkDUii5zfNp9ni5EKNImJT4=";
     stripRoot = false;
   };
 
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
   dontBuild = true;
 
   installPhase = ''
-    mkdir -p $out/Applications
-    mkdir -p $out/bin
+    runHook preInstall
+
+    mkdir -p $out/{Applications,bin}
     cp -r terminal-notifier.app $out/Applications
-    cat >$out/bin/terminal-notifier <<EOF
-    #!${runtimeShell}
-    cd $out/Applications/terminal-notifier.app
-    exec ./Contents/MacOS/terminal-notifier "\$@"
-    EOF
-    chmod +x $out/bin/terminal-notifier
+    makeWrapper \
+      $out/Applications/terminal-notifier.app/Contents/MacOS/terminal-notifier \
+      $out/bin/terminal-notifier \
+      --chdir $out/Applications/terminal-notifier.app
+
+    runHook postInstall
   '';
 
   meta = {
-    maintainers = with lib.maintainers; [ amarshall ];
+    description = "Send macOS User Notifications from the command-line";
     homepage = "https://github.com/julienXX/terminal-notifier";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ amarshall ];
     platforms = lib.platforms.darwin;
     mainProgram = "terminal-notifier";
   };
-}
+})
