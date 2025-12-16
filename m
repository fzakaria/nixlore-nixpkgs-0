From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywal16: fix missing dependency; allow build with backends
Date: Tue, 16 Dec 2025 13:03:09 +0000
Message-ID: <470945.rc2623205208@nixpkgs.nixlore.dev>
In-Reply-To: <470945.patch.b1c8fe74ed07@nixpkgs.nixlore.dev>
References: <470945@nixpkgs.nixlore.dev> <470945.patch.b1c8fe74ed07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470945#discussion_r2623205208
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pywal16/package.nix b/pkgs/by-name/py/pywal16/package.nix
> @@ -23,11 +31,22 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  dependencies =
> +    lib.optionals withColorthief optional-dependencies.colorthief
> +    ++ lib.optionals withColorz optional-dependencies.colorz
> +    ++ lib.optionals withFastColorthief optional-dependencies.fast-colorthief
> +    ++ lib.optionals withHaishoku optional-dependencies.haishoku
> +    ++ lib.optionals withModernColorthief optional-dependencies.modern_colorthief;

I think adding this doesn't make much sense as install python package `[ a b ]` should have the same effect with `[ a.(with [b]) ]`? That's what `optional-dependencies` is for.
