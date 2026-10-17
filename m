From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sat, 17 Oct 2026 16:18:24 +0000
Message-ID: <563175.rc4303432762@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.4d6c1a07a51c@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.4d6c1a07a51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4303432762
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
> @@ -170,6 +170,102 @@ Set this variable before running related tests.")
> [...]
> +   (equal
> +    (process-lines
> +     shell-file-name "-c"
> +     (concat
> +      "test \"${FONTCONFIG_FILE+x}\" != x && "
> +      "test \"${emacsWithPackages_fontconfigFile+x}\" != x && "
> +      "printf '%s\\n' ok"))
> +    '("ok"))))

- No need to test wrapped Emacs knows added fonts here.  It is tested in `with-packages-fonts-of-requested-packages-are-available`.
- We should test behaviors, not implementation details.  So do not test `emacsWithPackages_fontconfigFile`.
- One behavior to test is that unwrapped subprocess Emacs cannot see added fonts.  This probably should be done as part of `with-packages-fonts-of-requested-packages-are-available`.
- Another behavior to test is that subprocess `fc-list --quiet hack` exits 1.  This can also be done in `with-packages-fonts-of-requested-packages-are-available`.
