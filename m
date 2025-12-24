From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Wed, 24 Dec 2025 00:07:42 +0000
Message-ID: <473267.rc2644479379@nixpkgs.nixlore.dev>
In-Reply-To: <473267.patch.dd173a4c8f3b@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev> <473267.patch.dd173a4c8f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#discussion_r2644479379
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
> @@ -139,17 +143,53 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      export XDG_CONFIG_DIRS=@out@/etc/xdg''${XDG_CONFIG_DIRS:+:''${XDG_CONFIG_DIRS}}
>    '';
>  
> +  platformPath = # https://registry.khronos.org/OpenXR/specs/1.1/loader.html#architecture-identifiers
> +    {
> +      "i686-linux" = "i686";
> +      "x86_64-linux" = "x86_64";
> +      "aarch64-linux" = "aarch64";

This limits Monado to only these systems, while `meta.platforms` is `lib.platforms.linux`. Either extend this to cover all possible platforms, or set meta.platforms to these.
