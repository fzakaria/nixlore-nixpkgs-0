From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Tue, 20 Jan 2026 07:09:35 +0000
Message-ID: <473079.rc2707043787@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2707043787
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,203 @@
> [...]
> +            cmdline += ['-A', nix_attr]
> +            environment = os.environ
> +            environment['NIXPKGS_ALLOW_BROKEN'] = '1'
> +
> +            log.debug(f'Testing {nix_attr}')
> +            subprocess.run(cmdline, env=environment)
> +    else:
> +        log.warning(f'nix-instantiate: command not found')

It's better to fail fast.  We should not commit anything without any test.
