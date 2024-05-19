From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Sun, 19 May 2024 17:01:38 +0000
Message-ID: <306159.rc1606069022@nixpkgs.nixlore.dev>
In-Reply-To: <306159.rc1575944586@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev> <306159.rc1575944586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#discussion_r1606069022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +
> +      mkdir -p $out $bin $man/share
> +      make DESTDIR=$out MAN1_DIR=/share/man/man1 MAN5_DIR=/share/man/man5 TARGET_DIR=/bin install
> +      mv $out/bin $bin/bin
> +      mv $out/share/man $man/share/man
> +      mv $out/usr/share/polkit-1 $out/share/polkit-1

That's the standard way to move files from different outputs and emulating that through other means is discouraged, especially if some functionality is missing https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/multiple-outputs.sh#L105-L149

There is maybe some documentation missing, but that doesn't allow disregarding functions from stdenv.
