From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: migrate to by-name
Date: Mon, 06 Apr 2026 15:47:29 +0000
Message-ID: <507136.rc3040294256@nixpkgs.nixlore.dev>
In-Reply-To: <507136.patch.aa5028110f34@nixpkgs.nixlore.dev>
References: <507136@nixpkgs.nixlore.dev> <507136.patch.aa5028110f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507136#discussion_r3040294256
X-GitHub-Login: philiptaron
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

This change is a little mystifying to me.
