From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Sat, 28 Feb 2026 02:54:34 +0000
Message-ID: <473079.rc2866959423@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2866959423
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,254 @@
> [...]
> +            'nix_attrs': ['nongnuDevelPackages']
> +        },
> +    })
> +
> +    def master_sha (self) -> str:
> +        '''Return the SHA of current master tip.'''
> +        cmdline = ['git', 'ls-remote', '--branches', self.git_url, 'refs/heads/master']
> +        result = subprocess.run(cmdline, capture_output = True, text = True)

```suggestion
        result = subprocess.run(cmdline, capture_output = True, text = True, check=True)
```

exit if users do not provide a hash and we fail to get the latest hash
