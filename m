From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Wed, 16 Sep 2026 13:52:10 +0000
Message-ID: <563175.rc4026803227@nixpkgs.nixlore.dev>
In-Reply-To: <563175.r5223298569@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.r5223298569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4026803227
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
> @@ -45,7 +59,16 @@ runCommand "test-emacs-withPackages-wrapper"
> [...]
>      emacs --batch --load=with-packages \
>        --eval="(setq with-packages-non-batch-emacs-socket \"$nonBatchEmacsSocket\")" \
> +      --eval="(message \"daemon frame: %s\"
> +               (server-eval-at with-packages-non-batch-emacs-socket
> +                '(progn
> +                    (select-frame
> +                     (make-frame-on-display (getenv \"DISPLAY\")))
> +                    (framep (selected-frame)))))" \

This is specific to the font test.  Could you move it into the font test?

---

Tests should try to be side-effects-free.  Since `font-family-list` accepts a FRAME parameter, there is no need to call `select-frame`.

Maybe also delete that frame at the end of the font test?
