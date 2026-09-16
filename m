From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Wed, 16 Sep 2026 13:51:17 +0000
Message-ID: <563175.rc4026794895@nixpkgs.nixlore.dev>
In-Reply-To: <563175.r5223298569@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.r5223298569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4026794895
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
> @@ -37,6 +41,16 @@ runCommand "test-emacs-withPackages-wrapper"
> [...]
>    }
>    ''
> +    # The sandbox has no display server, but `font-family-list' (used by
> +    # `with-packages-fonts-of-requested-packages-are-available') needs a
> +    # GUI frame: a `--daemon' starts frameless, and `font-family-list' is
> +    # answered by the selected frame's font backend (nil on a frameless
> +    # daemon, as in `emacs -nw').  So run everything under Xvfb and give
> +    # the daemon a frame on that display before the tests run.

Something like this should be enough and to the point.


```suggestion
    # Some tests, such as the font test, need a GUI frame.
```

---

> nil on a frameless daemon, as in `emacs -nw'

This is a bit confusing:  `emacs -nw` is not frameless.
