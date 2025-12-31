From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Wed, 31 Dec 2025 05:15:58 +0000
Message-ID: <475201.rc2654819647@nixpkgs.nixlore.dev>
In-Reply-To: <475201.patch.ab729870ff8c@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev> <475201.patch.ab729870ff8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#discussion_r2654819647
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
> @@ -11,9 +11,9 @@ declare -g composerNoScripts
>  
>  declare -ga composerFlags=()
>  
> -[[ 1 == "${composerNoDev:-1}" ]] && composerFlags+=(--no-dev)
> -[[ 1 == "${composerNoPlugins:-1}" ]] && composerFlags+=(--no-plugins)
> -[[ 1 == "${composerNoScripts:-1}" ]] && composerFlags+=(--no-scripts)
> +[[ "${composerNoDev:-0}" == 1 ]] && composerFlags+=(--no-dev)

Nit-picking:

People typically do `test -n` and `test -z`, which is what `$stdenv/setup.sh` is using.

```suggestion
[[ -n "${composerNoDev-}" ]] && composerFlags+=(--no-dev)
```

(I cannot do multi-line comment on mobile GitHub pages, so please help fix other lines as well.)
