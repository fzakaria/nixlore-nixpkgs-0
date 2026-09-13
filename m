From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] emacs.pkgs.org-present-remote: ignore comp error of loading elnode
Date: Sun, 13 Sep 2026 04:10:43 +0000
Message-ID: <562769.patch.187949bb17cf@nixpkgs.nixlore.dev>
In-Reply-To: <562769@nixpkgs.nixlore.dev>
References: <562769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562769/commits/187949bb17cf84554d28403d3c0c101d42a0231c
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index ff1f40cfee7e..16b80c9dbd6b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1516,6 +1516,9 @@ let
 
           org-pdftools = mkHome super.org-pdftools;
 
+          # elisp error when loading elnode
+          org-present-remote = ignoreCompilationError super.org-present-remote;
+
           org-projectile = super.org-projectile.overrideAttrs (
             finalAttrs: previousAttrs: {
               # https://github.com/melpa/melpa/pull/9150
