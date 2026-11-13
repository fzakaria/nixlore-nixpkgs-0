From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: make MELPA updater point to origin/main branch
Date: Fri, 13 Nov 2026 23:32:16 +0000
Message-ID: <587889.patch.e72eb37c6857@nixpkgs.nixlore.dev>
In-Reply-To: <587889@nixpkgs.nixlore.dev>
References: <587889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587889/commits/e72eb37c6857d3099fcb86051543ea0eb911e40e
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/emacs/elisp-packages/update-melpa.el | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-melpa.el b/pkgs/applications/editors/emacs/elisp-packages/update-melpa.el
index 97343135ef0e..19ff2d868ee9 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/update-melpa.el
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-melpa.el
@@ -372,14 +372,14 @@ return Promise to resolve in that process."
          (lambda (repo)
            (promise-then
             (promise-then
-             (list-recipes repo "origin/master")
+             (list-recipes repo "origin/main")
              (lambda (recipe-names)
                (promise:make-thread #'index-recipe-commits
                                     ;; The indexer runs on a local git repository,
                                     ;; so it is CPU bound.
                                     ;; Adjust for core count + 2
                                     (semaphore-create 6 "local-indexer")
-                                    repo "origin/master"
+                                    repo "origin/main"
                                     ;; (seq-take recipe-names 20)
                                     recipe-names)))
             (lambda (res)
