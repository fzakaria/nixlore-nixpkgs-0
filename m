From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] emacs.pkgs.helm-words: do not depend on dictionary
Date: Sun, 25 Oct 2026 08:20:00 +0000
Message-ID: <578661.patch.543d3bedf925@nixpkgs.nixlore.dev>
In-Reply-To: <578661@nixpkgs.nixlore.dev>
References: <578661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578661/commits/543d3bedf925784a8d76df6df51507fc49f2d60a
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dictionary was removed[1] from MELPA because it in a builtin package
of Emacs >= 30.

[1]: https://github.com/melpa/melpa/commit/19aef561cc973c6bab7118dd666079f59c10198c
---
 .../emacs/elisp-packages/manual-packages/helm-words/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/helm-words/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/helm-words/package.nix
index 8e99b427cb44..60bca62395d4 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/helm-words/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/helm-words/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  dictionary,
   fetchFromGitHub,
   helm,
   melpaBuild,
@@ -18,7 +17,6 @@ melpaBuild {
   };
 
   packageRequires = [
-    dictionary
     helm
   ];
 
