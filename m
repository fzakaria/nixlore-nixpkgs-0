From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxHook: fix sphinxBuilders with __structuredAttrs
Date: Sat, 17 Oct 2026 04:08:45 +0000
Message-ID: <573479.rc4301285198@nixpkgs.nixlore.dev>
In-Reply-To: <573479.patch.0608057d5727@nixpkgs.nixlore.dev>
References: <573479@nixpkgs.nixlore.dev> <573479.patch.0608057d5727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573479#discussion_r4301285198
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
> @@ -30,11 +30,7 @@ buildSphinxPhase() {
> [...]
>      fi
>  
> -    if [ -n "${sphinxBuilders-}" ]; then
> -        eval "__sphinxBuilders=($sphinxBuilders)"
> -    else
> -        __sphinxBuilders=(html)
> -    fi
> +    concatTo __sphinxBuilders sphinxBuilders=html

```suggestion
    __sphinxBuilders=()
    concatTo __sphinxBuilders sphinxBuilders=html
```

In theory, if this hook was run more than once, the array could accumulate if it's not reset to empty first. The former behavior handled this in its own way.

Doubtful this is a problem in practice though, so as-is is surely fine.
