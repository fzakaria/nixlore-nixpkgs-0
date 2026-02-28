From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Sat, 28 Feb 2026 13:43:11 +0000
Message-ID: <473079.rc2867483375@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2867483375
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,254 @@
> [...]
> +    logger.debug('BEGIN')
> +
> +    for nix_attr in emacs_overlay.elisp_packages_set[name]['nix_attrs']:
> +
> +        cmdline = ['nix-instantiate', '--show-trace', here_directory.git_root(),
> +                   '-A', f'emacsPackages.{nix_attr}']
> +        environment = os.environ
> +        environment['NIXPKGS_ALLOW_BROKEN'] = '1'

Generally, it's better to make a copy of `os.environ` than to modify it in-place.  We can then modify the `os.environ.copy()` and pass the modified env to the `env` parameter of `run`.
