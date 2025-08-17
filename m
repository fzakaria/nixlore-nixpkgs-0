From: "thattemperature" <2719023332@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.eaf-*: add .nosearch to speed up startup
Date: Sun, 17 Aug 2025 15:18:52 +0000
Message-ID: <434498.patch.31218e47627f@nixpkgs.nixlore.dev>
In-Reply-To: <434498@nixpkgs.nixlore.dev>
References: <434498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434498/commits/31218e47627f6d9d0cceff285e0f4d8762e8a3f6
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/eaf-browser/default.nix | 1 +
 .../elisp-packages/manual-packages/eaf-image-viewer/package.nix  | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix
index 27cca359f5b8..537731d55d3e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix
@@ -45,6 +45,7 @@ melpaBuild (finalAttrs: {
 
   postInstall = ''
     LISPDIR=$out/share/emacs/site-lisp/elpa/${finalAttrs.ename}-${finalAttrs.melpaVersion}
+    touch node_modules/.nosearch
     cp -r node_modules $LISPDIR/
   '';
 
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-image-viewer/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-image-viewer/package.nix
index a302513e675c..23903346dee3 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-image-viewer/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-image-viewer/package.nix
@@ -42,6 +42,7 @@ melpaBuild (finalAttrs: {
 
   postInstall = ''
     LISPDIR=$out/share/emacs/site-lisp/elpa/${finalAttrs.ename}-${finalAttrs.melpaVersion}
+    touch node_modules/.nosearch
     cp -r node_modules $LISPDIR/
   '';
 
