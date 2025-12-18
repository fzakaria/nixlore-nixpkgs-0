From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Thu, 18 Dec 2025 09:05:13 +0000
Message-ID: <471851.rc2630190086@nixpkgs.nixlore.dev>
In-Reply-To: <471851.rc2629184878@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev> <471851.rc2629184878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#discussion_r2630190086
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -35,6 +35,22 @@ let
> [...]
> +  resolveUrl =
> +    url:
> +    let
> +      mirrorSplit = lib.match "mirror://([[:alpha:]]+)/(.+)" url;
> +      mirrorName = lib.head mirrorSplit;
> +      mirrorList =
> +        if lib.hasAttr mirrorName mirrors then
> +          mirrors."${mirrorName}"

Addressed in a separate commit before the main change.
