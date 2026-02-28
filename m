From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Sat, 28 Feb 2026 13:48:21 +0000
Message-ID: <473079.rc2867487344@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2867487344
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,254 @@
> [...]
> +
> +    if datestring == None:
> +        datestring = datetime.datetime.today().strftime('%Y-%m-%d')
> +        logger.debug(f'Date string not provided, using {datestring}')
> +    else:
> +        logger.debug(f'Date string was provided: {datestring}')
> +
> +    cmdline_verify = ['git', 'diff', '--exit-code', '--quiet', '--', basename]

```suggestion
    cmdline_verify = ['git', 'diff', '--quiet', '--', basename]
```

nit: `--quiet` implies `--exit-code`
