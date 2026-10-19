From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.nerd-icons: add font dependency
Date: Mon, 19 Oct 2026 17:11:14 +0000
Message-ID: <576050.patch.ba81fa3ac8e2@nixpkgs.nixlore.dev>
In-Reply-To: <576050@nixpkgs.nixlore.dev>
References: <576050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576050/commits/ba81fa3ac8e2aa66d49d4db7ae597585a238de84
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index db8bf70777f7..41c82ca37859 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1465,6 +1465,8 @@ let
           # empty tools/ncl-mode-keywords.el causing native-compiler-error-empty-byte
           ncl-mode = ignoreCompilationError super.ncl-mode;
 
+          nerd-icons = addPackageRequires super.nerd-icons [ pkgs.nerd-fonts.symbols-only ];
+
           # missing optional dependencies
           netease-cloud-music = addPackageRequires super.netease-cloud-music [ self.async ];
 
