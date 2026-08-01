From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.checksumdir: cleanup, fix
Date: Sat, 01 Aug 2026 21:31:55 +0000
Message-ID: <548074.rc3696698771@nixpkgs.nixlore.dev>
In-Reply-To: <548074.rc3695898267@nixpkgs.nixlore.dev>
References: <548074@nixpkgs.nixlore.dev> <548074.rc3695898267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548074#discussion_r3696698771
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/checksumdir/default.nix b/pkgs/development/python-modules/checksumdir/default.nix
> @@ -2,30 +2,50 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ setuptools ];
> +  # Upstream's pyproject.toml has no [build-system] table (PEP 517), so a source build falls back
> +  # to setuptools and loses the version.
> +  postPatch = ''
> +    printf '\n[build-system]\nrequires = ["poetry-core"]\nbuild-backend = "poetry.core.masonry.api"\n' >> pyproject.toml
> +  '';

I agree, this is not ideal, but having a separate file wouldn't be much cleaner according to me.
Thanks for the suggestion anyway.
