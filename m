From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: change recursive permissions from +w to +rwX
Date: Sun, 23 Aug 2026 01:21:35 +0000
Message-ID: <555543.rc3837433662@nixpkgs.nixlore.dev>
In-Reply-To: <555543.patch.9df3db0331a1@nixpkgs.nixlore.dev>
References: <555543@nixpkgs.nixlore.dev> <555543.patch.9df3db0331a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555543#discussion_r3837433662
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -83,7 +83,7 @@ lib.extendMkDerivation {
>          renamed="$TMPDIR/${tmpFilename}"
>          mv "$downloadedFile" "$renamed"
>          unpackFile "$renamed"
> -        chmod -R +w "$unpackDir"
> +        chmod -R +rwX "$unpackDir"

maybe `+wX` here instead? unsure exactly what the minimal change to get an archive where the files have 000 permissions to unpack and be moved into $out properly would be
