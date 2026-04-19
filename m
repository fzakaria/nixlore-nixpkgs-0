From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skypilot: 0.8.1 -> 0.12.0
Date: Sun, 19 Apr 2026 23:35:22 +0000
Message-ID: <511582.rc3107688847@nixpkgs.nixlore.dev>
In-Reply-To: <511582.rc3107654055@nixpkgs.nixlore.dev>
References: <511582@nixpkgs.nixlore.dev> <511582.rc3107654055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511582#discussion_r3107688847
X-GitHub-Login: daspk04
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

Thanks update it
