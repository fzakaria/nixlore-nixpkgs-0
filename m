From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_2: 2.0.0.2151 -> 2.2.0-develop.404, build from source
Date: Mon, 02 Nov 2026 14:10:58 +0000
Message-ID: <580770.rc4443379533@nixpkgs.nixlore.dev>
In-Reply-To: <580770.patch.3b358fb261ba@nixpkgs.nixlore.dev>
References: <580770@nixpkgs.nixlore.dev> <580770.patch.3b358fb261ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580770#discussion_r4443379533
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisparr_2/package.nix b/pkgs/by-name/wh/whisparr_2/package.nix
> @@ -1,97 +1,189 @@
> [...]
> +  ];
> +
> +  # https://github.com/NixOS/nixpkgs/pull/491217
> +  dotnetTestFlags = lib.optionals stdenvNoCC.buildPlatform.isDarwin [
> +    "--environment:DOTNET_SYSTEM_NET_DISABLEIPV6=1"
> +  ];
> +
> +  testFilters = [

Do we want reason comments for the skipped tests?
