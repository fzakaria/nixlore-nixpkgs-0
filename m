From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Wed, 28 Jan 2026 06:23:31 +0000
Message-ID: <484169.rc2735039698@nixpkgs.nixlore.dev>
In-Reply-To: <484169.patch.ec60ef02e12d@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev> <484169.patch.ec60ef02e12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2735039698
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
> @@ -0,0 +1,88 @@
> [...]
> +  options.services.bentopdf = {
> +    enable = lib.mkEnableOption "bentopdf Privacy First PDF Toolkit";
> +
> +    package = lib.mkPackageOption pkgs "bentopdf" {
> +      extraDescription = ''
> +        To use the "normal mode" variant of bentopdf, which includes all socials, marketing and explanatory texts, set this option to `pkgs.bentopdf.override { simpleMode = false; }`.
> +      '';
> +    };

I vehemently disagree with this.

Will most users want to use simple mode? Yes, probably. But look at it like this:

The upstream author(s) of bentopdf did not *have* to allow simple mode. They built their project with socials and explanatory texts, and then kindly added the option to (actively) remove those.

Setting simple mode by default here feels like abusing that generosity. And IMO it's more important to maintain a good relationship with upstream authors than to have one less line in our personal nix configs.
