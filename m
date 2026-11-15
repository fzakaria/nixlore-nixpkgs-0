From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] navidromePlugins.lyrics-plugin: 8.1.0 -> 9.2.0; navidromePlugins.build*: run tests
Date: Sun, 15 Nov 2026 15:26:49 +0000
Message-ID: <586076.rc4578999545@nixpkgs.nixlore.dev>
In-Reply-To: <586076.rc4575942229@nixpkgs.nixlore.dev>
References: <586076@nixpkgs.nixlore.dev> <586076.rc4575942229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586076#discussion_r4578999545
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix
> @@ -22,17 +24,32 @@ lib.extendMkDerivation {
> [...]
> +        inherit
> +          pname
> +          version
> +          src
> +          cargoHash
> +          ;
> +        doCheck = true;
> +        dontCargoInstall = true;

`checkType` here instead as it looks like it doesn't bubble down if you set `cargoCheckType` just for future info when I come back to reference this PR later. Go does not have an equivalent.
