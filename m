From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: refactor withPackages test and add more tests
Date: Sat, 25 Jul 2026 15:04:41 +0000
Message-ID: <544747.rc3650382577@nixpkgs.nixlore.dev>
In-Reply-To: <544747.rc3650327298@nixpkgs.nixlore.dev>
References: <544747@nixpkgs.nixlore.dev> <544747.rc3650327298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544747#discussion_r3650382577
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
> @@ -108,10 +108,22 @@ Return t if the test passes.  Otherwise, return nil."
>    with-packages-default-is-loaded
>    with-packages-early-default-is-loaded-before-default)
>  
> +(defun with-packages-no-jit-native-comp ()
> +  "Test no JIT native-comp is triggered during non-batch tests.
> +This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'."
> +  ;; Give Emacs some time to generate JIT native-comp results.
> +  (sleep-for 2.5)

There is another `sleepFor` in `with-packages--wait-for-file`.  So two `sleepFor`s in total for non-batch tests.

I also do not like `sleepFor`.  However, I cannot see how to get rid of it.  The non-batch Emacs launched by datch is like `emacs &` in bash.  If you have an idea, please share it.
