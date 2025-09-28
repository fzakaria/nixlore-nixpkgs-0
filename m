From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Sun, 28 Sep 2025 02:37:52 +0000
Message-ID: <433247.rc2384444264@nixpkgs.nixlore.dev>
In-Reply-To: <433247.rc2384426290@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.rc2384426290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2384444264
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,287 @@
> [...]
> +    ];
> +
> +    # Apply patches for OCP settings
> +    postPatch = ''
> +      (cat ocp.toml | yj -tj; echo '${ocpSettings}') |
> +        jq -s '.[0] * .[1]' | yj -jt > ocp.toml.1
> +      mv ocp.toml.1 ocp.toml
> +    '';

Thank you, for some reason it didn't occur to me to use the Nix tools for writing TOML :)
