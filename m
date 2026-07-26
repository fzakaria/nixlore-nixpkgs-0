From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: refactor withPackages test and add more tests
Date: Sun, 26 Jul 2026 10:05:11 +0000
Message-ID: <544747.rc3652244223@nixpkgs.nixlore.dev>
In-Reply-To: <544747.rc3650327298@nixpkgs.nixlore.dev>
References: <544747@nixpkgs.nixlore.dev> <544747.rc3650327298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544747#discussion_r3652244223
X-GitHub-Login: panchoh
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

We could launch that instance enabling `server-mode`, and then communicate with it via `emacsclient` for an orderly shutdown.
But the problem remains that we have to give it enough time for the mischivous `.eln` or `.elc` files to (not) appear.

At any rate, I wouldn’t miss any sleep about this. Let’s merge, and we can review it later if it becomes an issue.
