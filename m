From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skypilot: 0.8.1 -> 0.12.0
Date: Sun, 19 Apr 2026 23:07:58 +0000
Message-ID: <511582.rc3107654055@nixpkgs.nixlore.dev>
In-Reply-To: <511582.patch.be48fe65306b@nixpkgs.nixlore.dev>
References: <511582@nixpkgs.nixlore.dev> <511582.patch.be48fe65306b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511582#discussion_r3107654055
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skypilot/package.nix b/pkgs/by-name/sk/skypilot/package.nix
> @@ -1,48 +1,240 @@
> [...]
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  postPatch = ''
> +    sed -i 's/casbin/pycasbin/g' sky/setup_files/dependencies.py
> +    sed -i '/buildkite-test-collector/d' pyproject.toml

Why not `substituteInPlace`?
