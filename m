From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huenicorn: init at 1.0.11
Date: Sat, 09 Aug 2025 01:10:48 +0000
Message-ID: <432136.rc2264175943@nixpkgs.nixlore.dev>
In-Reply-To: <432136.rc2264168470@nixpkgs.nixlore.dev>
References: <432136@nixpkgs.nixlore.dev> <432136.rc2264168470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432136#discussion_r2264175943
X-GitHub-Login: yzhou216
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

Yes, if you don't run the hooks, you've basically modified the standard environment.  A user might want to override a phase, and it's easier to just keep the environment conventional.
