From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Sat, 28 Feb 2026 13:44:52 +0000
Message-ID: <473079.rc2867484835@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2867484835
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,254 @@
> [...]
> +        cmdline = ['nix-instantiate', '--show-trace', here_directory.git_root(),
> +                   '-A', f'emacsPackages.{nix_attr}']
> +        environment = os.environ
> +        environment['NIXPKGS_ALLOW_BROKEN'] = '1'
> +
> +        logger.info(f'Testing {nix_attr}')
> +        # TODO: capture the output (to put it in the logfile).
> +        result = subprocess.run(cmdline, capture_output = True, text = True)

```suggestion
        result = subprocess.run(cmdline, capture_output = True, text = True, check=True)
```

If it fails, we should exit.
