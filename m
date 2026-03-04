From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Wed, 04 Mar 2026 17:34:00 +0000
Message-ID: <496253.rc2885137358@nixpkgs.nixlore.dev>
In-Reply-To: <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2885137358
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -61,94 +66,26 @@ rustPlatform.buildRustPackage (
> [...]
> -      rm -r $out/grammars
> +      mkdir -p $out
>        ln -s ${grammarsFarm} $out/grammars
> -      count=$(ls -1 "$out/grammars/" | wc -l)
> -      if [ "$count" -ne ${toString lockedGrammarsCount} ]; then
> -        echo "Expected ${toString lockedGrammarsCount} grammars, found $count"
> -        exit 1
> -      fi

Also I just realized you dropped this part too, why? Was it a typo?

I think it should be left and adapted for when `grammars` is not `null`.
