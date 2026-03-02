From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Mon, 02 Mar 2026 07:51:50 +0000
Message-ID: <473079.rc2870991851@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2870991851
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,254 @@
> [...]
> +    return parser
> +
> +def get_logger (loglevel: int) -> logging.Logger:
> +    '''Return a basic logging facility to emit messages over console (stdout).'''
> +    logger = logging.getLogger('update-from-overlay')
> +    # Set the lowest level here, so that it does not clobber the one provided by
> +    # the function argument
> +    logger.setLevel(logging.DEBUG)

Why not just set level to `loglevel`?
