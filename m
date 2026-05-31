From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: add ability to use alternative gui toolkits
Date: Sun, 31 May 2026 14:40:34 +0000
Message-ID: <526194.rc3330374522@nixpkgs.nixlore.dev>
In-Reply-To: <526194.patch.bc4112bfe70e@nixpkgs.nixlore.dev>
References: <526194@nixpkgs.nixlore.dev> <526194.patch.bc4112bfe70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526194#discussion_r3330374522
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ladybird.nix b/nixos/modules/programs/ladybird.nix
> @@ -2,19 +2,52 @@
> [...]
>  in
>  {
> -  options = {
> -    programs.ladybird.enable = lib.mkEnableOption "the Ladybird web browser";
> -  };
> +  options.programs.ladybird = {
> +    enable = lib.mkEnableOption "the Ladybird web browser";
> +    package = lib.mkPackageOption pkgs "ladybird" { };

I think adding this option is enough. Then the user can override the package however they like.
