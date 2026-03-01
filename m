From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: rework env handling in process.run_wrapper
Date: Sun, 01 Mar 2026 21:00:01 +0000
Message-ID: <493085.c3981016337@nixpkgs.nixlore.dev>
In-Reply-To: <493085@nixpkgs.nixlore.dev>
References: <493085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493085#issuecomment-3981016337
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My guess would be the following two removed lines in `process.py` are currently missing:
> 
> ```python
>         if extra_env:
>             env = os.environ | extra_env
> ```
> 
> Without these, local processes with `env != None` don't inherit the environment from the parent process. They only get the `resolved_env`, which includes just the given variables.

No, avoiding merging the current environment and the passed environment is exactly why this PR was created. I think what we want is to only preserve the environment for the `nix-copy-closure` call.
