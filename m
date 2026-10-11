From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syntax-highlight: fix CLI app bundle lookup
Date: Sun, 11 Oct 2026 18:51:39 +0000
Message-ID: <572917.patch.af2e58303b6b@nixpkgs.nixlore.dev>
In-Reply-To: <572917@nixpkgs.nixlore.dev>
References: <572917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572917/commits/af2e58303b6b005c71b1cd2ade70e85072d7fcbe
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syntax-highlight/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/syntax-highlight/package.nix b/pkgs/by-name/sy/syntax-highlight/package.nix
index 5e9c832cabd3..bcfdadb679a5 100644
--- a/pkgs/by-name/sy/syntax-highlight/package.nix
+++ b/pkgs/by-name/sy/syntax-highlight/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  makeWrapper,
   nix-update-script,
 }:
 
@@ -18,15 +19,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     stripRoot = false;
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
   installPhase = ''
     runHook preInstall
 
     mkdir -p "$out/Applications" "$out/bin"
     cp -R "Syntax Highlight.app" "$out/Applications/"
 
-    ln -s \
+    # The CLI cannot locate its app bundle when invoked through $PATH.
+    makeWrapper \
       "$out/Applications/Syntax Highlight.app/Contents/Resources/syntax_highlight_cli" \
-      "$out/bin/syntax_highlight_cli"
+      "$out/bin/syntax_highlight_cli" \
+      --add-flags --app \
+      --add-flags "\"$out/Applications/Syntax Highlight.app\""
 
     runHook postInstall
   '';
