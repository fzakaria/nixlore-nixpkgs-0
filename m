From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Wed, 29 Jul 2026 01:31:22 +0000
Message-ID: <544993.rc3670325584@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc3652627958@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc3652627958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3670325584
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    dune install --prefix $out ${pname-compat}
> +    # coqide-server still mainly uses the Coq name
> +    ln -s $out/bin/coqidetop $out/bin/rocqidetop
> +    ln -s $out/lib/${pname-compat} $out/lib/${pname}
> +    ln -s $out/lib/${pname-compat} $OCAMLFIND_DESTDIR/${pname-compat}

I attempted this but unfortunately, when `useDune = true`, the build fails at this line:
<https://github.com/NixOS/nixpkgs/blob/21a67dc470149f337cecafbe965d8d252a390518/pkgs/build-support/rocq/default.nix#L225>

Even `rocq-core` uses `useDune` but also defines a custom `installPhase` different from the `useDune=true` one
<https://github.com/NixOS/nixpkgs/blob/21a67dc470149f337cecafbe965d8d252a390518/pkgs/applications/science/logic/rocq-core/default.nix#L173>

I removed the buildPhase by simply defining `opam-name`, but didn't manage to simplify the installPhase. I still defined `postInstall` scripts since the `ln -s` lines are not really part of the main `dune install` process.

_edit: used permalinks instead_
