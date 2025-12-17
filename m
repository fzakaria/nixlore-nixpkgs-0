From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxfmt: init at 0.18.0
Date: Wed, 17 Dec 2025 13:57:25 +0000
Message-ID: <469778.rc2627177720@nixpkgs.nixlore.dev>
In-Reply-To: <469778.rc2616868966@nixpkgs.nixlore.dev>
References: <469778@nixpkgs.nixlore.dev> <469778.rc2616868966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469778#discussion_r2627177720
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxfmt/package.nix b/pkgs/by-name/ox/oxfmt/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-DKxNV5oSMiltAsWIRJAre4HmmuNgZYBKJpbMBflI9y4=";
> +  };
> +
> +  pnpmDeps = pnpm_10.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    fetcherVersion = 1;
> +    hash = "sha256-GygN945QzAj7fp5QeKVIaqzErqFLkjt0fg1iQGDC8Ec=";

Thanks for your comment.
I initially built `oxfmt` on aarch64-darwin and obtained that hash (https://github.com/NixOS/nixpkgs/compare/42d19fd27afc0a224872cb1f4e61332c09b1b31e..3806266263b8bf6e6fe5c73e3f75a2a4d1b7300f).
To resolve this error, we likely need to include platform-specific hashes.
