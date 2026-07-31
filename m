From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 21:30:51 +0000
Message-ID: <547493.rc3693481697@nixpkgs.nixlore.dev>
In-Reply-To: <547493.rc3690421486@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.rc3690421486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3693481697
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kenjutu-kjn/package.nix b/pkgs/by-name/ke/kenjutu-kjn/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "kenjutu-kjn";
> +  version = "0.2.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "Yuki-bun";
> +    repo = "kenjutu";
> +    rev = "797c7a8f220d3202f7b94100a4e89721b3b2bf01";

I would classify this as a blocker. 
Standard nixpkgs convention is to use `tag` for tagged releases. Mutable tags are an edge case. Using tags provides better readability and compatibility with [auto update tools](https://wiki.nixos.org/wiki/Nixpkgs/Automatic_Updates) .
If upstream actually regularly force-pushes or moves tags in practice, we can switch to `rev` then, but let's follow standard conventions for now.
