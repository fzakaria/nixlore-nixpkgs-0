From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Thu, 30 Jul 2026 12:26:03 +0000
Message-ID: <432872.rc3682621001@nixpkgs.nixlore.dev>
In-Reply-To: <432872.patch.9c63d3e05291@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev> <432872.patch.9c63d3e05291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#discussion_r3682621001
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamdl/package.nix b/pkgs/by-name/ga/gamdl/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      ;
> +    hash = "sha256-qUpS+FxPxGt+692epTQLXjN1BsD2Wi0XK6lHnwArpu8=";
> +  };
> +
> +  nativeBuildInputs = with rustPlatform; [
> +    cargoSetupHook
> +    maturinBuildHook
> +  ];

For pyproject-based Python packages using maturin, nixpkgs typically puts `cargoSetupHook`/`maturinBuildHook` in `build-system` (not `nativeBuildInputs`) so they are applied in the expected order with the default pyproject hooks (see e.g. `pkgs/development/python-modules/ast-serialize/default.nix:25-29`). Moving these hooks to `build-system` helps avoid surprising hook ordering and aligns with existing patterns.
