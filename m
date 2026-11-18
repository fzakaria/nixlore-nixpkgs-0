From: "sg-qwt" <115715554+sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.consult-ghostel: use same source as ghostel
Date: Wed, 18 Nov 2026 16:44:17 +0000
Message-ID: <589990.patch.614ee2af5c9a@nixpkgs.nixlore.dev>
In-Reply-To: <589990@nixpkgs.nixlore.dev>
References: <589990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589990/commits/614ee2af5c9a202ee22a59dab5864883b49eedac
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 1cc907f2c43b..a7ea88b6828b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -953,6 +953,9 @@ let
           # needs network during compilation
           consult-gh-with-pr-review = ignoreCompilationError super.consult-gh-with-pr-review;
 
+          # tightly coupled to ghostel (from manual-packages), use the same source
+          consult-ghostel = externalSrc super.consult-ghostel self.ghostel;
+
           counsel-gtags = ignoreCompilationError super.counsel-gtags; # elisp error
 
           # https://github.com/fuxialexander/counsel-notmuch/issues/3
