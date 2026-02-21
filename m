From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{shellingham,git-dummy}: cleanup
Date: Sat, 21 Feb 2026 23:53:15 +0000
Message-ID: <492860.rc2836841712@nixpkgs.nixlore.dev>
In-Reply-To: <492860.rc2836812894@nixpkgs.nixlore.dev>
References: <492860@nixpkgs.nixlore.dev> <492860.rc2836812894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492860#discussion_r2836841712
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shellingham/default.nix b/pkgs/development/python-modules/shellingham/default.nix
> @@ -2,24 +2,32 @@
> [...]
> -    tag = version;
> +    tag = finalAttrs.version;
>      hash = "sha256-xeBo3Ok+XPrHN4nQd7M8/11leSV/8z1f7Sj33+HFVtQ=";
>    };
>  
> -  nativeBuildInputs = [ setuptools ];
> +  postPatch = ''
> +    substituteInPlace src/shellingham/posix/ps.py \

I was hoping to fix the darwin build. Now it fails with:
```
Successfully installed git_dummy-0.1.2-py3-none-any.whl
Shell  not supported.
Shell  not supported.
Shell  not supported.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/xprv7aq8jwdx9y3mpk9gq4jwiq9b395b-python3.13-git-dummy-0.1.2/share/bash-completion/completions/git-dummy.bash' does not exist or has zero size
```

But without this patch, it fails with:
```
FileNotFoundError: [Errno 2] No such file or directory: 'ps'
```
