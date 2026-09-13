From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.lispy: restore package requirements
Date: Sun, 13 Sep 2026 13:25:16 +0000
Message-ID: <562889.patch.56a7f682bc63@nixpkgs.nixlore.dev>
In-Reply-To: <562889@nixpkgs.nixlore.dev>
References: <562889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562889/commits/56a7f682bc6393639f96b9227d7f1ac0f16b6d10
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MELPA's package-build no longer reads <name>-pkg.el as a metadata
source, and lispy only declares its dependencies there. The latest
MELPA archive.json thus lists no deps for lispy, so once the recipes
are refreshed byte-compilation fails with:

  Cannot open load file: No such file or directory, swiper

emacs-overlay already ships that data. Upstream has been inactive
since 2023, so add the dependencies here.

Link: https://github.com/melpa/melpa/commit/ce48c8475144800fc1150607353df958afadf2ed
Link: https://github.com/nix-community/emacs-overlay/issues/552
Assisted-by: Claude Code (Claude Opus 5)
---
 .../emacs/elisp-packages/melpa-packages.nix      | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 3b751d53d1fb..f52611981bb3 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1370,9 +1370,19 @@ let
             }
           );
 
-          # https://github.com/abo-abo/lispy/pull/683
-          # missing optional dependencies
-          lispy = addPackageRequires (mkHome super.lispy) [ self.indium ];
+          lispy = addPackageRequires (mkHome super.lispy) [
+            # MELPA no longer reads lispy-pkg.el, the only place lispy
+            # declares its dependencies
+            # https://github.com/melpa/melpa/commit/ce48c8475144800fc1150607353df958afadf2ed
+            self.ace-window
+            self.hydra
+            self.iedit
+            self.swiper
+            self.zoutline
+            # https://github.com/abo-abo/lispy/pull/683
+            # missing optional dependencies
+            self.indium
+          ];
 
           lsp-origami = ignoreCompilationError super.lsp-origami; # elisp error
 
