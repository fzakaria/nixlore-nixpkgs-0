From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neowall: init at 0.4.2
Date: Sat, 06 Dec 2025 21:41:16 +0000
Message-ID: <468526.rc2595547652@nixpkgs.nixlore.dev>
In-Reply-To: <468526.patch.c7d0ac1d83e4@nixpkgs.nixlore.dev>
References: <468526@nixpkgs.nixlore.dev> <468526.patch.c7d0ac1d83e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468526#discussion_r2595547652
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neowall/package.nix b/pkgs/by-name/ne/neowall/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    install -Dm755 build/bin/neowall $out/bin/neowall
> +    install -Dm644 config/config.vibe $out/share/neowall/config.vibe
> +    install -Dm644 config/neowall.vibe $out/share/neowall/neowall.vibe
> +    for f in examples/shaders/*.glsl; do
> +      install -Dm644 "$f" "$out/share/neowall/shaders/$(basename $f)"
> +    done
> +    install -Dm644 LICENSE $out/share/licenses/${finallAttrs.pname}/LICENSE

hardcode pname. don't use substitution. its an antipattern
