From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huenicorn: init at 1.0.11
Date: Sat, 09 Aug 2025 05:43:11 +0000
Message-ID: <432136.rc2264532749@nixpkgs.nixlore.dev>
In-Reply-To: <432136.rc2264168470@nixpkgs.nixlore.dev>
References: <432136@nixpkgs.nixlore.dev> <432136.rc2264168470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432136#discussion_r2264532749
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/huenicorn/package.nix b/pkgs/by-name/hu/huenicorn/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    util-linux
> +    libselinux
> +    libsepol
> +  ];
> +
> +  installPhase = ''
> +    mkdir $out/bin -p
> +    cp huenicorn $out/bin

> so when I override installPhase it will no longer execute preInstall and postInstall?

yep, they are only run from the default value of the phase and, if the phase is overridden, need to be restored, so that a user can just `postInstall` or `preInstall` to modify some files they want

> what do these do

they allow adding extra commands in phases without overriding them. every standard phase (unpack, configure, build, install, fixup) has them
