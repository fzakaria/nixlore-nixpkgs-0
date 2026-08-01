From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] emacs: remove override for packages that are removed from ELPAs
Date: Sat, 01 Aug 2026 13:54:58 +0000
Message-ID: <548095.patch.dca91925519c@nixpkgs.nixlore.dev>
In-Reply-To: <548095@nixpkgs.nixlore.dev>
References: <548095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548095/commits/dca91925519c86720b0b3653973b3caf2071b50c
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix       | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 66941ed76987..d1ede02be3b0 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -396,8 +396,6 @@ let
             };
           });
 
-          evil-magit = buildWithGit super.evil-magit;
-
           eopengrok = buildWithGit super.eopengrok;
 
           forge = buildWithGit super.forge;
@@ -444,8 +442,6 @@ let
 
           magit-gitflow = buildWithGit super.magit-gitflow;
 
-          magithub = ignoreCompilationError (buildWithGit super.magithub); # elisp error
-
           magit-svn = buildWithGit super.magit-svn;
 
           kubernetes = buildWithGit super.kubernetes;
@@ -458,8 +454,6 @@ let
 
           gerrit = buildWithGit super.gerrit;
 
-          gerrit-download = buildWithGit super.gerrit-download;
-
           github-pullrequest = buildWithGit super.github-pullrequest;
 
           jist = buildWithGit super.jist;
@@ -476,8 +470,6 @@ let
 
           magit-patch-changelog = buildWithGit super.magit-patch-changelog;
 
-          magit-circleci = buildWithGit super.magit-circleci;
-
           # https://github.com/dandavison/magit-delta/issues/30
           magit-delta = addPackageRequires (buildWithGit super.magit-delta) [ self.dash ];
 
