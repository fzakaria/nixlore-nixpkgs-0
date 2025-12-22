From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Mon, 22 Dec 2025 15:21:43 +0000
Message-ID: <473267.rc2640227125@nixpkgs.nixlore.dev>
In-Reply-To: <473267.rc2639900130@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev> <473267.rc2639900130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#discussion_r2640227125
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
> @@ -139,17 +143,53 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  platformPath =
> +    {
> +      "i686-linux" = "i686";
> +      "x86_64-linux" = "x86_64";
> +      "aarch64-linux" = "aarch64";
> +    }
> +    ."${stdenv.hostPlatform.system}";

I've added the comment about the platform here.
