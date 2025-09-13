From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix compilation against gcc15
Date: Sat, 13 Sep 2025 15:55:07 +0000
Message-ID: <442632.rc2346804966@nixpkgs.nixlore.dev>
In-Reply-To: <442632.patch.44f169c5e837@nixpkgs.nixlore.dev>
References: <442632@nixpkgs.nixlore.dev> <442632.patch.44f169c5e837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442632#discussion_r2346804966
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
> @@ -55,6 +55,13 @@ stdenv.mkDerivation rec {
> [...]
>      ./darwin-__rdtsc.patch
> +    # fix compilation with gcc15
> +    # https://bitbucket.org/multicoreware/x265_git/pull-requests/36
> +    (fetchpatch2 {
> +      url = "https://bitbucket.org/reenignearcher/x265_git/commits/43e696a388ddf4ce5f4b9f756e726544b6310092/raw";
> +      stripLen = 1;
> +      hash = "sha256-QSxo7hGNjRk+d/s3chlmiLmj0h8xSsjEnon7hITK5nY=";
> +    })

We need to vendor this unmerged PR [for reproducibility](https://github.com/NixOS/nixpkgs/blob/7628ad6523e9a85d84db831959a93837f0a57452/pkgs/README.md#fetching-patches). LGTM otherwise.
