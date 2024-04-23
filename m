From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Tue, 23 Apr 2024 09:28:14 +0000
Message-ID: <306159.rc1575944586@nixpkgs.nixlore.dev>
In-Reply-To: <306159.patch.de952769e4e0@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev> <306159.patch.de952769e4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#discussion_r1575944586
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

To move things between outputs, please use moveToOutput. Also I think manpages should be moved automatically in fixupPhase
