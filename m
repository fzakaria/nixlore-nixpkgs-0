From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.hatch-regex-commit: 0.0.3 -> 0.0.4
Date: Wed, 01 Oct 2025 06:23:13 +0000
Message-ID: <447533.rc2393565952@nixpkgs.nixlore.dev>
In-Reply-To: <447533.patch.3af1d1148d0b@nixpkgs.nixlore.dev>
References: <447533@nixpkgs.nixlore.dev> <447533.patch.3af1d1148d0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447533#discussion_r2393565952
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatch-regex-commit/default.nix b/pkgs/development/python-modules/hatch-regex-commit/default.nix
> @@ -3,34 +3,32 @@
> [...]
> +      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
>    '';
>  
>    build-system = [ hatchling ];
>  
>    dependencies = [ hatchling ];
>  
> +  nativeCheckInputs = [ pytest-cov-stub ];

I just realized we're not even running the tests, so this can probably be removed.
If not, it should be put in `build-system` I assume.
