From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Sun, 01 Mar 2026 00:06:20 +0000
Message-ID: <473079.rc2868042538@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2868042538
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,254 @@
> [...]
> +    # Set the lowest level here, so that it does not clobber the one provided by
> +    # the function argument
> +    logger.setLevel(logging.DEBUG)
> +
> +    console_formatter = logging.Formatter(fmt='%(asctime)s - %(levelname)s - %(funcName)s - %(message)s',
> +                                          datefmt='[%Y-%m-%d %H:%M:%S]')
> +
> +    console_handler = logging.StreamHandler(stream = sys.stdout)

```suggestion
    console_handler = logging.StreamHandler()
```

log usually goes to `stderr`, which is also the default behaviour of `StreamHandler`.  Do not forget to change the docstring.

I am fine with either stdout or stderr.
