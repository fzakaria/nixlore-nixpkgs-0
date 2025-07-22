From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Tue, 22 Jul 2025 12:58:11 +0000
Message-ID: <426525.rc2222454236@nixpkgs.nixlore.dev>
In-Reply-To: <426525.patch.9d4bbcda3a04@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev> <426525.patch.9d4bbcda3a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#discussion_r2222454236
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phira/package.nix b/pkgs/by-name/ph/phira/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  # The developer put assets necessary for this test in gitignore, so it cannot run.
> +  checkFlags = [ "--skip test_parse_chart" ];
> +
> +  postInstall =
> +    let
> +      # There are some assets that the developer put in gitignore but are required to launch the game,
> +      # so we grab them from the binary release.
> +      bin-src = fetchurl {

You can put this in `passthru` and reference with `finalAttrs.passthru.bin-src`, so it is overridable.
