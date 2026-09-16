From: "RazYang" <RazYang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Wed, 16 Sep 2026 12:27:38 +0000
Message-ID: <509697.rc4025990355@nixpkgs.nixlore.dev>
In-Reply-To: <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r4025990355
X-GitHub-Login: RazYang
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

IIUC the savedVars logic got ported but [ignoreVars](https://github.com/lisanna-dettwyler/nix/blob/fc618ec26845357841e3bdaa51544457d7181f0e/src/nix/develop.cc#L319) didn't — with nix now exec'ing bin/run-shell as-is there's no second filtering pass anymore, so wouldn't HOME=/homeless-shelter and NIX_BUILD_TOP=/build leak into the dumped env? The latter also seems to make the -z NIX_BUILD_TOP guard below a no-op, leaving TMPDIR pointing at a nonexistent /build
