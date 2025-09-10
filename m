From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-macros-plugin: 1.0.5 -> 1.3.9
Date: Wed, 10 Sep 2025 05:00:38 +0000
Message-ID: <439723.rc2335556299@nixpkgs.nixlore.dev>
In-Reply-To: <439723.patch.5fcf09051edc@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev> <439723.patch.5fcf09051edc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723#discussion_r2335556299
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix b/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    hash = "sha256-bL7oWWDoF+zH34XSwFY2H9op/97zO43HS+oO6lNFEr4=";
> +  };
> +
> +  # we do not have bew and mkdocs-d2-plugin is also not packaged in nixpkgs,
> +  # so we skip the assertion
> +  postPatch = ''
> +    substituteInPlace test/plugin_d2/test_t2.py \
> +      --replace-fail 'brew' 'false'

I would rather add `test/plugin_d2/test_t2.py` to `disabledTestPaths` (with a comment stating the reason)
