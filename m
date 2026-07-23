From: "mvitale1989" <mvitale1989@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Thu, 23 Jul 2026 17:43:47 +0000
Message-ID: <521006.rc3640185297@nixpkgs.nixlore.dev>
In-Reply-To: <521006.rc3638681100@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.rc3638681100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3640185297
X-GitHub-Login: mvitale1989
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netplan/package.nix b/pkgs/by-name/ne/netplan/package.nix
> @@ -9,68 +9,94 @@
> [...]
> -    # from upstream https://github.com/canonical/netplan/blob/ee0d5df7b1dfbc3197865f02c724204b955e0e58/rpm/netplan.spec#L81
> -    sed -e "s/-Werror//g" -i Makefile
> +  postPatch = ''
> +    for mesonBooleanOption in "testing" "unit_testing"; do
> +      substituteInPlace meson_options.txt --replace-fail \
> +        "option('$mesonBooleanOption', type: 'boolean', value: true)" \
> +        "option('$mesonBooleanOption', type: 'boolean', value: false)"
> +    done

Done, thank you for the suggestion!
