From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacs.pkgs.ebuild-mode: drop this manual package
Date: Sat, 10 Oct 2026 09:34:27 +0000
Message-ID: <572430.patch.7d158d38083c@nixpkgs.nixlore.dev>
In-Reply-To: <572430@nixpkgs.nixlore.dev>
References: <572430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572430/commits/7d158d38083cead5d5486d7b91df25437645fa51
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will be added again in the next commit as a NonGNU ELPA package.
---
 .../manual-packages/ebuild-mode/package.nix   | 22 -------------------
 1 file changed, 22 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/package.nix
deleted file mode 100644
index cff3f6205861..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/package.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  lib,
-  melpaBuild,
-  fetchzip,
-}:
-
-melpaBuild (finalAttrs: {
-  pname = "ebuild-mode";
-  version = "1.86";
-
-  src = fetchzip {
-    url = "https://gitweb.gentoo.org/proj/ebuild-mode.git/snapshot/ebuild-mode-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-wuUZce+9VE5pthm6QPrPJFUGML6Tuv2mnY9cqkSFZo8=";
-  };
-
-  meta = {
-    homepage = "https://gitweb.gentoo.org/proj/ebuild-mode.git/";
-    description = "Major modes for Gentoo package files";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-  };
-})
