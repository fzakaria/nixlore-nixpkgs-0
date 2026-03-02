From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Mon, 02 Mar 2026 07:54:20 +0000
Message-ID: <473079.rc2871001823@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2871001823
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,254 @@
> [...]
> +        '--loglevel',
> +        help = 'Level of noisiness of logging messages. Values currently supported: INFO (default), DEBUG.',
> +        default = 'InFo'
> +    )
> +
> +    return parser
> +
> +def get_logger (loglevel: int) -> logging.Logger:

This function seems too complicated for what it does.  I think it is enough to call `logging.basicConfig(format=..., level=...)` and then use the root loggger directly via `logging.info()`.
