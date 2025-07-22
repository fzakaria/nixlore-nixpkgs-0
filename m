From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Tue, 22 Jul 2025 20:11:56 +0000
Message-ID: <426525.rc2223733875@nixpkgs.nixlore.dev>
In-Reply-To: <426525.rc2222454236@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev> <426525.rc2222454236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#discussion_r2223733875
X-GitHub-Login: UlyssesZh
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

It is now overridable as a package argument.
