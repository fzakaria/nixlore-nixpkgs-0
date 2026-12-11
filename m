From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] lsp-plugins: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:17:40 +0000
Message-ID: <600695.patch.28784937f862@nixpkgs.nixlore.dev>
In-Reply-To: <600695@nixpkgs.nixlore.dev>
References: <600695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600695/commits/28784937f862a4bb2f043ddc00380fb82f3156ad
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsp-plugins/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ls/lsp-plugins/package.nix b/pkgs/by-name/ls/lsp-plugins/package.nix
index 880b93e8ee10..eae5b9cad38d 100644
--- a/pkgs/by-name/ls/lsp-plugins/package.nix
+++ b/pkgs/by-name/ls/lsp-plugins/package.nix
@@ -59,6 +59,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '$(shell pkg-config --variable=pluginsdir gstreamer-1.0)' '$(LIBDIR)/gstreamer-1.0'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     php
     pkg-config
@@ -88,7 +91,9 @@ stdenv.mkDerivation (finalAttrs: {
   configurePhase = ''
     runHook preConfigure
 
-    make $makeFlags config SUB_FEATURES="${lib.concatStringsSep " " subFeatures}"
+    local flagsArray=()
+    concatTo flagsArray makeFlags
+    make "''${flagsArray[@]}" config SUB_FEATURES="${lib.concatStringsSep " " subFeatures}"
 
     runHook postConfigure
   '';
