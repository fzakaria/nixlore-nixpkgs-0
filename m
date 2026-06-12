From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run0-sudo-shim: init at 1.3.1
Date: Fri, 12 Jun 2026 16:50:15 +0000
Message-ID: <531037.rc3404901664@nixpkgs.nixlore.dev>
In-Reply-To: <531037.rc3404533660@nixpkgs.nixlore.dev>
References: <531037@nixpkgs.nixlore.dev> <531037.rc3404533660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531037#discussion_r3404901664
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/run0-sudo-shim/package.nix b/pkgs/by-name/ru/run0-sudo-shim/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  coreutils,
> +  polkit-stdin-agent,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "run0-sudo-shim";

delaying that decision till then will probably not hurt either way and i feel like i should get a better grasp on our exact threat model and if the vectors actually work like i think they do. any input is appreciated on that front.

Edit: till then i am open to both having and not having the unwrapped/wrapped from the start or adding it later as we could indeed just add an alias. One could also argue that changing the behavior of the package to be wrapped might be more breaking to downstream consumers as it would silently change.

I would just sleep a night over it and see if till then anyone has more opinions.
