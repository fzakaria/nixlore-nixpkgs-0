From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] emacs: check indentation when building files of withPackages test
Date: Mon, 28 Sep 2026 02:02:55 +0000
Message-ID: <567720.patch.d3ed4ef68ba6@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/d3ed4ef68ba6fb998fa6face4455aed253bee596
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/wrapper-test/default.nix     | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index 92467db6db6d..5fd1fcf9fcab 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -45,6 +45,24 @@ let
             "{}" \
             --eval='(setopt checkdoc-arguments-in-order-flag t)' \
             --funcall=checkdoc-batch
+
+        lintEachFile \
+          emacs --batch \
+            "{}" \
+            --eval='
+              (progn
+                ;; load indentation settings, if any, see (info "(emacs) Lisp Indent")
+                (eval-buffer)
+                (indent-region (point-min) (point-max))
+                (with-current-buffer
+                    (diff-no-select buffer-file-name (current-buffer) nil t)
+                  (goto-char (point-min))
+                  (condition-case nil
+                      (let ((case-fold-search nil))
+                        (search-forward "Diff finished (no differences)"))
+                    (search-failed
+                     (princ (buffer-string))
+                     (error "%s" "File indentation is wrong")))))'
       '';
     };
 in
