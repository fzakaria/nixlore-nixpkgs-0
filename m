From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Mon, 09 Mar 2026 22:06:25 +0000
Message-ID: <479404.rc2908183470@nixpkgs.nixlore.dev>
In-Reply-To: <479404.patch.95f3d6da26f2@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev> <479404.patch.95f3d6da26f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#discussion_r2908183470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openarc/package.nix b/pkgs/by-name/op/openarc/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    dkimpy
> +  ];
> +
> +  # The build sandbox breaks these file permission tests
> +  preCheck = ''
> +    substituteInPlace test/test_config.py \
> +      --replace-fail "def test_config_requiresafekeys" "def disabled_test_config_requiresafekeys"
> +  '';

Why not use the pytestCheckHook here? Would that work?
