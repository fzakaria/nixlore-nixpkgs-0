From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-tsp: init at 0.5.0
Date: Thu, 24 Jul 2025 03:52:25 +0000
Message-ID: <427160.rc2227267523@nixpkgs.nixlore.dev>
In-Reply-To: <427160.rc2226473559@nixpkgs.nixlore.dev>
References: <427160@nixpkgs.nixlore.dev> <427160.rc2226473559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427160#discussion_r2227267523
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-tsp/default.nix b/pkgs/development/python-modules/python-tsp/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  # Rename some dependencies
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "poetry>=0.12" "poetry-core>=0.12" \
> +      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api"
> +  '';

The `pythonRelaxDeps` will relax the version requirement, and the `pythonRemoveDeps` will remove that dependency. Both of them cannot rename the dependency. Maybe remove the dependencies also works, but I think it is not good as rename it.
