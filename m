From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arf: init at 0.6.0
Date: Tue, 22 Sep 2026 18:42:23 +0000
Message-ID: <507808.rc4075135496@nixpkgs.nixlore.dev>
In-Reply-To: <507808.rc4069500790@nixpkgs.nixlore.dev>
References: <507808@nixpkgs.nixlore.dev> <507808.rc4069500790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507808#discussion_r4075135496
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arf/package.nix b/pkgs/by-name/ar/arf/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    "--skip=history::history_menu_selection_replaces_existing_buffer"
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/arf \
> +      --prefix PATH : ${lib.makeBinPath [ R ]} \
> +      --set R_HOME ${R}/lib/R
> +  '';

I second this. Why not provide `arf` and `arfWrapper` in analog to `R` and `rWrapper` that both exist in nixpkgs?
