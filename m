From: "neil-lobo" <neil-lobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatterino: fix git commit display
Date: Mon, 01 Sep 2025 04:43:02 +0000
Message-ID: <435434.rc2312872425@nixpkgs.nixlore.dev>
In-Reply-To: <435434.rc2301341485@nixpkgs.nixlore.dev>
References: <435434@nixpkgs.nixlore.dev> <435434.rc2301341485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435434#discussion_r2312872425
X-GitHub-Login: neil-lobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatterino2/package.nix b/pkgs/by-name/ch/chatterino2/package.nix
> @@ -18,8 +18,13 @@
> [...]
>          tag = "v${finalAttrs.version}";
> -        hash = "sha256-W2sqlqL6aa68aQ3nE161G64x7K7p8iByX03g1dseQbs=";
> +        hash = "sha256-IHnMKlWPowJdd+pmpi2w438bjpy4nvAGewfm7Nvdy0k=";
>          fetchSubmodules = true;
> +        leaveDotGit = true;
> +        postFetch = ''
> +          git -C $out rev-parse --short HEAD > $out/GIT_HASH
> +          rm -rf $out/.git

These `.git` files are already deterministic. I don't have a problem removing them but i don't see a reason to either 

@NyCodeGHG @0Supa do you have an opinion?
