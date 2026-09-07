From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skggm: init at 0.2.8-unstable-2025-06-14
Date: Mon, 07 Sep 2026 09:26:08 +0000
Message-ID: <559907.rc3948350317@nixpkgs.nixlore.dev>
In-Reply-To: <559907.rc3937681449@nixpkgs.nixlore.dev>
References: <559907@nixpkgs.nixlore.dev> <559907.rc3937681449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559907#discussion_r3948350317
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skggm/default.nix b/pkgs/development/python-modules/skggm/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +    rev = "6792fe7d0079bb7c62e701921e37782a209234cb";
> +    hash = "sha256-+9XxvmcWo4GMv4n+/NV/3J+pQbMkktEoy5U1c19DsEg=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace-fail "numpy>=1.12.1, <2.0" "numpy>=1.12.1" \
> +      --replace-fail "scikit-learn>=1.1.13" "scikit-learn>=1.1.3" \

yeah, I replaced these with the minimal required set of `pythonRelaxDeps`/`pythonRemoveDeps` in the latest push/rebase.
