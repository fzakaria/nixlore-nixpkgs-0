From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 17:54:26 +0000
Message-ID: <487363.rc2783833768@nixpkgs.nixlore.dev>
In-Reply-To: <487363.rc2782150087@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev> <487363.rc2782150087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#discussion_r2783833768
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -102,24 +103,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --replace-fail "| check-git-abc" "" \
>        --replace-fail 'new=$$(cd abc 2>/dev/null && git rev-parse HEAD 2>/dev/null || echo none)' 'new=none'
>  
> +    # Patch setup.py to use external ABC for Pyosys bindings
> +    if [ -e setup.py ]; then
> +      substituteInPlace setup.py \
> +        --replace-fail '"ABCEXTERNAL=",' '"ABCEXTERNAL=${lib.getExe abc-verifier}",'
> +    fi

It always exists but is used only when python is enabled. In order to keep it minimal or not changing hashes I did it this way. I may be wrong.
