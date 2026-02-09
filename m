From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 11:36:48 +0000
Message-ID: <487363.rc2782150087@nixpkgs.nixlore.dev>
In-Reply-To: <487363.patch.12d4df91bdfb@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev> <487363.patch.12d4df91bdfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#discussion_r2782150087
X-GitHub-Login: GaetanLepage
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

Why is this conditional? `setup.py` only exists when `enablePython` is `true`? 
If so:
```nix
...
''
# Patch setup.py to use external ABC for Pyosys bindings
+ lib.optionalString ''
  substituteInPlace setup.py \
    --replace-fail \
      '"ABCEXTERNAL=",' \
      '"ABCEXTERNAL=${lib.getExe abc-verifier}",'
''
+ ''
...
'';
```
