From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] phosh: 0.44.1 -> 0.48.0
Date: Thu, 14 Aug 2025 17:29:53 +0000
Message-ID: <433732.rc2277292604@nixpkgs.nixlore.dev>
In-Reply-To: <433732.patch.97c7fb1c7f16@nixpkgs.nixlore.dev>
References: <433732@nixpkgs.nixlore.dev> <433732.patch.97c7fb1c7f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433732#discussion_r2277292604
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phoc/package.nix b/pkgs/by-name/ph/phoc/package.nix
> @@ -29,15 +29,11 @@
> [...]
> -    group = "World";
> -    owner = "Phosh";
> -    repo = "phoc";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-Whke7wTRp5NaRauiiQZLjs0pSD1uAyr0aAhlK5e1+Hw=";
> +  src = fetchurl {
> +    url = with finalAttrs; "https://sources.phosh.mobi/releases/${pname}/${pname}-${version}.tar.xz";
> +    hash = "sha256-42ewCfFiYxhCQbrY7ossFvbwKIVSrajIkPEiUWnYaCs=";

This needs to be built from GitLab, not fetched as a tarball.
