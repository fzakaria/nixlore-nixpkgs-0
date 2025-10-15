From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireminipro: init at v0.0.7
Date: Wed, 15 Oct 2025 13:04:04 +0000
Message-ID: <452097.rc2432486555@nixpkgs.nixlore.dev>
In-Reply-To: <452097.rc2431249015@nixpkgs.nixlore.dev>
References: <452097@nixpkgs.nixlore.dev> <452097.rc2431249015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452097#discussion_r2432486555
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fireminipro/package.nix b/pkgs/by-name/fi/fireminipro/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    minipro
> +    libxkbcommon
> +    mesa
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D fireminipro $out/bin/fireminipro

Looking at all nixpkgs only 46 packages use the switch `--target-directory` of the 4484 uses of install. I'm all for changing it but would like to know why or what style/rule this falls under. The rules seem to change every time I open a PR so it's a bit frustrating to get continual lint feedback as a causal package maintainer that conflicts with what I see in nixpkgs.
