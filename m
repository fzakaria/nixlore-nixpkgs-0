From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prefab-ui: init at 0.19.1
Date: Mon, 04 May 2026 07:00:55 +0000
Message-ID: <510123.rc3179843478@nixpkgs.nixlore.dev>
In-Reply-To: <510123.patch.8d8cdf8cfe09@nixpkgs.nixlore.dev>
References: <510123@nixpkgs.nixlore.dev> <510123.patch.8d8cdf8cfe09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510123#discussion_r3179843478
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefab-ui/default.nix b/pkgs/development/python-modules/prefab-ui/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    # Remove the `dev` command; this command is _not_ user-facing
> +    # and fails entirely in nix because it needs several
> +    # undocumented dependencies (npx, uv, etc) and tries to
> +    # generate files in the repository root, i.e. the Nix store.
> +    sed -i '/app.command(dev_app)/d' src/prefab_ui/cli/cli.py

Could this be done with `substituteInPlace` instead?
