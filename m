From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Fri, 25 Sep 2026 00:00:03 +0000
Message-ID: <563175.rc4099697049@nixpkgs.nixlore.dev>
In-Reply-To: <563175.r5311673746@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.r5311673746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4099697049
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
> @@ -112,11 +112,13 @@ Return test result, a list of values.  Each is non-nil if the test passes."
> [...]
> +(defmacro define-with-packages-non-batch-ert-test (test-name &optional expected-result)
>    "See `with-packages--run-non-batch-test' for how the test is run."
> -  (declare (indent 1) (debug (symbolp)))
> +  (declare (indent 1) (debug (symbolp &optional form)))
>    (cl-check-type test-name symbol)
>    `(ert-deftest ,test-name ()
> +     ,@(when expected-result
> +         `(:expected-result ,expected-result))

What about this implementation?  It should support skip and expected failure.

(Personally I would make it a separate commit before introducing font-related things.)

```diff
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -112,11 +112,13 @@ Return test result, a list of values.  Each is non-nil if the test passes."
      ;; Run the non-batch test and return test result.
      (eval-in-non-batch-emacs `(,test-name)))))
 
-(defmacro define-with-packages-non-batch-ert-test (test-name)
-  "See `with-packages--run-non-batch-test' for how the test is run."
-  (declare (indent 1) (debug (symbolp)))
+(defmacro define-with-packages-non-batch-ert-test (test-name &rest ert-forms)
+  "See `with-packages--run-non-batch-test' for how the test is run.
+ERT-FORMS are placed at the start of the ERT test."
+  (declare (indent 1) (debug (symbolp &rest sexp)))
   (cl-check-type test-name symbol)
   `(ert-deftest ,test-name ()
+     ,@ert-forms
      (should (stringp with-packages-non-batch-emacs-socket))
      (should (file-readable-p with-packages-non-batch-emacs-socket))
      (let ((test-result (with-packages--run-non-batch-test (quote ,test-name))))
```
