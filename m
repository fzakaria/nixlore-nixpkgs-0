From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: enable lexical-binding in some files to fix warnings
Date: Fri, 11 Sep 2026 08:28:09 +0000
Message-ID: <562210.patch.325ee6c0db7e@nixpkgs.nixlore.dev>
In-Reply-To: <562210@nixpkgs.nixlore.dev>
References: <562210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562210/commits/325ee6c0db7e6acdaec398658f0aafad6704835b
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs 31 introduces warnings like this:

  Warning (files): Missing `lexical-binding' cookie in "/nix/store/hash-elpa2nix.el".
  You can add one with `M-x elisp-enable-lexical-binding RET'.
---
 pkgs/applications/editors/emacs/build-support/elpa2nix.el       | 2 ++
 pkgs/applications/editors/emacs/build-support/melpa2nix.el      | 2 ++
 .../editors/emacs/build-support/mk-wrapper-subdirs.el           | 2 ++
 3 files changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/emacs/build-support/elpa2nix.el b/pkgs/applications/editors/emacs/build-support/elpa2nix.el
index 5b363b7b6640..4622442f7492 100644
--- a/pkgs/applications/editors/emacs/build-support/elpa2nix.el
+++ b/pkgs/applications/editors/emacs/build-support/elpa2nix.el
@@ -1,3 +1,5 @@
+;; -*- lexical-binding: t; -*-
+
 (require 'package)
 (package-initialize)
 
diff --git a/pkgs/applications/editors/emacs/build-support/melpa2nix.el b/pkgs/applications/editors/emacs/build-support/melpa2nix.el
index f2cb334f4c41..28ae9b65c5da 100644
--- a/pkgs/applications/editors/emacs/build-support/melpa2nix.el
+++ b/pkgs/applications/editors/emacs/build-support/melpa2nix.el
@@ -1,3 +1,5 @@
+;; -*- lexical-binding: t; -*-
+
 (require 'package-recipe)
 (require 'package-build)
 
diff --git a/pkgs/applications/editors/emacs/build-support/mk-wrapper-subdirs.el b/pkgs/applications/editors/emacs/build-support/mk-wrapper-subdirs.el
index 7d30400a5c65..caca513047a4 100644
--- a/pkgs/applications/editors/emacs/build-support/mk-wrapper-subdirs.el
+++ b/pkgs/applications/editors/emacs/build-support/mk-wrapper-subdirs.el
@@ -1,3 +1,5 @@
+;; -*- lexical-binding: t; -*-
+
 (defmacro mk-subdirs-expr (path)
   `(setq load-path
          (delete-dups (append '(,path)
