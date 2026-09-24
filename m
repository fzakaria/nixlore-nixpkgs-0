From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Thu, 24 Sep 2026 19:31:55 +0000
Message-ID: <563175.rc4097642585@nixpkgs.nixlore.dev>
In-Reply-To: <563175.r5308965946@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.r5308965946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4097642585
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
> @@ -37,15 +59,7 @@ runCommand "test-emacs-withPackages-wrapper"
> [...]
> -    nonBatchEmacsSocket="$PWD/non-batch-emacs-socket"
> -    emacs --daemon="$nonBatchEmacsSocket"
> -
> -    emacs --batch --load=with-packages \
> -      --eval="(setq with-packages-non-batch-emacs-socket \"$nonBatchEmacsSocket\")" \
> -      --funcall=ert-run-tests-batch-and-exit
> -
> +    # Some tests, such as the font test, need a GUI frame.

```suggestion
    # Some tests, such as the font test, need a graphical frame.
```

After checking Emacs and Elisp manuals, I find that "graphical frame" is used more than "GUI frame".
