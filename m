From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/31] emacs: refer to *Message* buffer via messages-buffer in test
Date: Mon, 28 Sep 2026 02:02:47 +0000
Message-ID: <567720.patch.44f530354930@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/44f53035493066f9082f55ba73d28e59b8303f3e
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(info "(elisp) Logging Messages") says:

> Any Lisp code that needs to access the ‘*Messages*’ buffer directly
> and wants to ensure that it exists should use the function
> ‘messages-buffer’.
---
 .../editors/emacs/build-support/wrapper-test/with-packages.el   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index b17616eaeabd..9df059d8228e 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -172,7 +172,7 @@ which can be used to add skip condition and :expected-result."
 (defun with-packages-unwrapped-site-start-is-loaded-quietly ()
   (list (with-packages-unwrapped-site-start-is-loaded)
         (not (save-excursion
-               (with-current-buffer "*Messages*"
+               (with-current-buffer (messages-buffer)
                  (goto-char (point-min))
                  (save-match-data
                    (re-search-forward (rx line-start
