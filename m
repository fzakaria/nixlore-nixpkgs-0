From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: migrate to by-name
Date: Mon, 06 Apr 2026 23:10:43 +0000
Message-ID: <507136.rc3042124198@nixpkgs.nixlore.dev>
In-Reply-To: <507136.rc3040294256@nixpkgs.nixlore.dev>
References: <507136@nixpkgs.nixlore.dev> <507136.rc3040294256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507136#discussion_r3042124198
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12379,7 +12377,33 @@ with pkgs;
> [...]
> +      ''
> +        mkdir -p $out/lib
> +        mkdir -p $out/include
> +        ${ghcName} ${src} -staticlib -outputdir . -o $out/lib/${name}.a -stubdir $out/include
> +        for file in ${ghc}/lib/${ghcName}-${ghc.version}/include/*; do
> +          ln -sv $file $out/include
> +        done
> +      '';

It was originally in `os-specific/darwin` but imported at the top level. It can’t be moved to `by-name` because it’s a function, so I inlined it. I could leave it alone, but I’d rather not have things under `os-specific/darwin` that aren’t in the package set.
