From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Sat, 28 Feb 2026 04:51:43 +0000
Message-ID: <473079.rc2867060219@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2867060219
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,254 @@
> [...]
> +@dataclasses.dataclass
> +class HereDirectory:
> +    path : pathlib.Path = pathlib.Path('.').resolve()
> +
> +    def git_root(self) -> pathlib.Path:
> +        '''Returns the root directory of Git repository.'''
> +        cmdline = ['git', 'rev-parse', '--show-toplevel']
> +        result = subprocess.run(cmdline, capture_output = True, text = True)

```suggestion
        result = subprocess.run(cmdline, capture_output = True, text = True, check=True)
```

If this fails, then `check_fileset` fails.  It makes sense to exit if we cannot test the result (via `check_fileset`).
