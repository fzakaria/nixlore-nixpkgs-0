From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/tests: Use --option to enable abort-on-warn
Date: Mon, 08 Dec 2025 18:26:16 +0000
Message-ID: <468901.c3628442210@nixpkgs.nixlore.dev>
In-Reply-To: <468901@nixpkgs.nixlore.dev>
References: <468901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468901#issuecomment-3628442210
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird, I made it intentionally compatible with the old `lib.warn`.
> 
> ```
> $ NIX_ABORT_ON_WARN=1 nix-instantiate --eval --expr 'builtins.warn "hoi" null'
> evaluation warning: hoi
> error:
>        … while calling the 'warn' builtin
>          at «string»:1:1:
>             1| builtins.warn "hoi" null
>              | ^
> 
>        error: aborting to reveal stack trace of warning, as abort-on-warn is set
> ```

I know _you_ did, but we want to get rid of environment variables, and the Lix implementation of builtins.warn isn't going to support the legacy environment variable.
