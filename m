From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Wed, 24 Apr 2024 20:05:34 +0000
Message-ID: <306159.rc1578459869@nixpkgs.nixlore.dev>
In-Reply-To: <306159.rc1575944586@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev> <306159.rc1575944586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#discussion_r1578459869
X-GitHub-Login: lolbinarycat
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

moveToOutput is seemingly undocumented, and i think relying on implicit behavior would make the derivation harder to understand.
