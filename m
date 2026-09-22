From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Tue, 22 Sep 2026 16:19:58 +0000
Message-ID: <509697.rc4073876799@nixpkgs.nixlore.dev>
In-Reply-To: <509697.rc4025990355@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.rc4025990355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r4073876799
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/get-env.sh b/pkgs/stdenv/get-env.sh
> @@ -0,0 +1,306 @@
> [...]
> +    printf '\n'
> +
> +    for var in "${__saved_vars[@]}"; do
> +        printf '%s="$%s${nix_saved_%s:+:$nix_saved_%s}"\n' "$var" "$var" "$var" "$var"
> +    done
> +    printf '\n'
> +
> +    printf '%s\n'   'if [[ -z "${NIX_BUILD_TOP:-}" ]]; then'

Great catch, thank you! Fixed.
