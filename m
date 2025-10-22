From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Wed, 22 Oct 2025 07:30:06 +0000
Message-ID: <454213.rc2450699987@nixpkgs.nixlore.dev>
In-Reply-To: <454213.rc2450685710@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.rc2450685710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2450699987
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
> @@ -0,0 +1,83 @@
> [...]
> +in
> +{
> +  options.services.bentopdf = {
> +    enable = lib.mkEnableOption "bentopdf, a privacy-first PDF toolkit";
> +
> +    package = lib.mkPackageOption pkgs "bentopdf" {
> +      extraDescription = ''
> +        Set this to `pkgs.bentopdf.simple` to use a version of the default `pkgs.bentopdf` package with all marketing, socials, etc. removed.

I'd wager this will be a very common usecase. IMO this should be available as a (sub-)package. It's also not something that should be handled in the module, since this is a compile-time flag. Do you have any objections to the current `pkgs.bentopdf.simple` approach?
