From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.video: Fix build & install
Date: Thu, 13 Nov 2025 16:04:39 +0000
Message-ID: <458729.rc2524047918@nixpkgs.nixlore.dev>
In-Reply-To: <458729.rc2523433272@nixpkgs.nixlore.dev>
References: <458729@nixpkgs.nixlore.dev> <458729.rc2523433272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458729#discussion_r2524047918
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/video/default.nix b/pkgs/development/octave-modules/video/default.nix
> @@ -18,8 +20,20 @@ buildOctavePackage rec {
> [...]
> +  preBuild = ''
> +    pushd src
> +    patchShebangs bootstrap configure
> +    ./bootstrap
> +    ./configure
> +    popd
> +
> +    tar --transform 's,^,${pname}-${version}/,' -cz * -f ${pname}-${version}.tar.gz

Ok. This is a new antipattern to me, but I'm not active in nixpkgs, so that's on me.

Fixed.
