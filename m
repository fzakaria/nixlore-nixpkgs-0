From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filestash: init at 0-unstable-2025-12-05
Date: Sun, 07 Dec 2025 06:16:30 +0000
Message-ID: <468176.rc2596020251@nixpkgs.nixlore.dev>
In-Reply-To: <468176.patch.898eb62a0612@nixpkgs.nixlore.dev>
References: <468176@nixpkgs.nixlore.dev> <468176.patch.898eb62a0612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468176#discussion_r2596020251
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filestash/package.nix b/pkgs/by-name/fi/filestash/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +      substituteInPlace "$f" --replace-quiet "-l:libz.a" "-lz"
> +    done
> +
> +    # Constants set via ldflags.
> +    substituteInPlace server/common/constants.go --replace-fail "//go:generate go run ../generator/constants.go" ""
> +  '';
> +
> +  doCheck = true;

isn't that the default?
