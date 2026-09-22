From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arf: init at 0.6.0
Date: Tue, 22 Sep 2026 07:52:31 +0000
Message-ID: <507808.rc4069500790@nixpkgs.nixlore.dev>
In-Reply-To: <507808.patch.18a3a82fa24f@nixpkgs.nixlore.dev>
References: <507808@nixpkgs.nixlore.dev> <507808.patch.18a3a82fa24f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507808#discussion_r4069500790
X-GitHub-Login: chvp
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

I'm not sure about this wrapper. My colleagues and I would like to be able to bring our own R, which is made harder by this wrapper. Sure, `arf` needs an R, but I would leave it to the consumer of this package to provide that (or at least make an `arf-unwrapped` that makes that possible).
