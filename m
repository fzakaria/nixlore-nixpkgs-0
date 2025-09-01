From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatterino: fix git commit display
Date: Mon, 01 Sep 2025 04:59:16 +0000
Message-ID: <435434.rc2312887920@nixpkgs.nixlore.dev>
In-Reply-To: <435434.rc2301341485@nixpkgs.nixlore.dev>
References: <435434@nixpkgs.nixlore.dev> <435434.rc2301341485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435434#discussion_r2312887920
X-GitHub-Login: NyCodeGHG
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

They are deterministic for a specific git version, but the format is not guaranteed to be stable between git versions. We should remove all .git directories to not break the FOD hash on git updates.
