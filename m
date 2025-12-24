From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Wed, 24 Dec 2025 04:00:03 +0000
Message-ID: <473267.rc2644733910@nixpkgs.nixlore.dev>
In-Reply-To: <473267.rc2644479379@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev> <473267.rc2644479379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#discussion_r2644733910
X-GitHub-Login: Red-M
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

I've modified the way this is handled, if this new method isn't acceptable then I'll change `meta.platforms` to match the reduced set.
