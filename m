From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sat, 17 Oct 2026 16:16:21 +0000
Message-ID: <563175.rc4303423155@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4303423155
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -42,191 +43,241 @@ let
> [...]
> +              ;; or empty.
> +              ((equal xdg-data-dirs wrapper-site-data)
> +                (setenv "XDG_DATA_DIRS"
> +                        (when (equal was-set "x") "")))
> +
> +              ;; Remove exactly the prefix added by wrapper.sh.
> +              ((and xdg-data-dirs
> +                    (string-prefix-p prefix xdg-data-dirs))

```suggestion
               ;; Remove exactly the prefix added by wrapper.sh.
               ((and xdg-data-dirs
                     (string-prefix-p prefix xdg-data-dirs))
```
