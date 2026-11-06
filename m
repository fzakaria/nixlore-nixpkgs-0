From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia.withPackages: two performance improvements
Date: Fri, 06 Nov 2026 21:29:38 +0000
Message-ID: <569972.rc4497814042@nixpkgs.nixlore.dev>
In-Reply-To: <569972.patch.a052bfe56767@nixpkgs.nixlore.dev>
References: <569972@nixpkgs.nixlore.dev> <569972.patch.a052bfe56767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569972#discussion_r4497814042
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/depot.nix b/pkgs/development/julia-modules/depot.nix
> @@ -62,7 +62,11 @@ runCommand "julia-depot"
>        cp "$project/Project.toml" "$JULIA_PROJECT/Project.toml"
>  
>        mkdir -p $out/depot/artifacts
> -      export JULIA_DEPOT_PATH="$out/depot"
> +
> +      # Keep Julia's own depots on the path, to avoid recompiling stdlibs
> +      bundledDepots=$(julia --startup-file=no -e 'print(join(Base.DEPOT_PATH[2:end], ":"))')

We should make this a passthru of julia so that no shelling out is required?
