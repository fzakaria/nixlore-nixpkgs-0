From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.difftastic: patch executable path
Date: Sat, 08 Aug 2026 10:10:11 +0000
Message-ID: <550447.patch.5ba09adb3315@nixpkgs.nixlore.dev>
In-Reply-To: <550447@nixpkgs.nixlore.dev>
References: <550447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550447/commits/5ba09adb331570f59d72575dc2ffb960dc88c76f
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix        | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 841a1498caf6..0c6b2e3ed34b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -990,6 +990,13 @@ let
           # missing optional dependencies: text-translator, not on any ELPA
           dic-lookup-w3m = ignoreCompilationError super.dic-lookup-w3m;
 
+          difftastic = super.difftastic.overrideAttrs (attrs: {
+            postPatch = attrs.postPatch or "" + ''
+              substituteInPlace difftastic.el \
+                --replace-fail 'difftastic-executable "difft"' 'difftastic-executable "${lib.getExe pkgs.difftastic}"'
+            '';
+          });
+
           # https://github.com/nlamirault/dionysos/issues/17
           dionysos = addPackageRequires super.dionysos [ self.f ];
 
