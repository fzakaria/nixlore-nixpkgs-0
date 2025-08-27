From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] aic8800: init at 1.0.7
Date: Wed, 27 Aug 2025 09:07:31 +0000
Message-ID: <437452.rc2303344493@nixpkgs.nixlore.dev>
In-Reply-To: <437452.r3158971492@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev> <437452.r3158971492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452#discussion_r2303344493
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aic8800/package.nix b/pkgs/by-name/ai/aic8800/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    files="$unpackRoot/lib/firmware"
> +    dest="$out/lib/firmware"
> +    sourceRoot="$unpackRoot/usr/src/${pname}-${version}"
> +    cd "$sourceRoot"
> +  '';
> +
> +  prePatch = ''
> +    cd $sourceRoot

Are the `cd` call truly necessary? `stdenv` should do this by default.
