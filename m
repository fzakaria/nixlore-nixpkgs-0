From: "ggirol-rc" <ggirol-rc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comby: 1.8.1 -> 1.8.1-unstable-2026-06-08
Date: Wed, 21 Oct 2026 11:17:13 +0000
Message-ID: <573092.rc4336129969@nixpkgs.nixlore.dev>
In-Reply-To: <573092.rc4335517794@nixpkgs.nixlore.dev>
References: <573092@nixpkgs.nixlore.dev> <573092.rc4335517794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573092#discussion_r4336129969
X-GitHub-Login: ggirol-rc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
> @@ -9,45 +9,37 @@
> [...]
> +      preConfigure ? "",
>      }:
> -    ocamlPackages.buildDunePackage rec {
> -      inherit pname preBuild;
> -      version = "1.8.1";
> +    ocamlPackages.buildDunePackage {
> +      inherit pname preConfigure;
> +      version = "1.8.1-unstable-2026-06-08";

I think the rule says "last-tag-unstable-commit-date" so that when 1.8.2 is released nix-env still sees an increasing version number.
