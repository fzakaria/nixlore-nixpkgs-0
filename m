From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: fix build failure with Qt 6.10
Date: Thu, 23 Oct 2025 14:01:07 +0000
Message-ID: <454758.rc2455254378@nixpkgs.nixlore.dev>
In-Reply-To: <454758.patch.2f9a730105bb@nixpkgs.nixlore.dev>
References: <454758@nixpkgs.nixlore.dev> <454758.patch.2f9a730105bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454758#discussion_r2455254378
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
> @@ -77,6 +78,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # Remove musescore > 4.6.3
> +    (fetchpatch2 {
> +      url = "https://patch-diff.githubusercontent.com/raw/musescore/MuseScore/pull/30667.patch";
> +      hash = "sha256-FY2F3UqxXI5tNmKzMWJDxZ7gbXzxDcQzd8TTi2mGvrU=";
> +    })
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-Wno-interference-size";

I don't like this. I think it is not needed if https://github.com/musescore/MuseScore/pull/30422 is fetched too. My PR also includes the update and it now works:

- https://github.com/NixOS/nixpkgs/pull/454915

I still made it a draft because I wish to fetch the merge commit of https://github.com/musescore/MuseScore/pull/30691 instead of `https://github.com/musescore/MuseScore/pull/30691.patch`.
