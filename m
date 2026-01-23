From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.codeowners: init at 0.8.0
Date: Fri, 23 Jan 2026 12:09:16 +0000
Message-ID: <482664.rc2720949756@nixpkgs.nixlore.dev>
In-Reply-To: <482664.rc2718085389@nixpkgs.nixlore.dev>
References: <482664@nixpkgs.nixlore.dev> <482664.rc2718085389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482664#discussion_r2720949756
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codeowners/default.nix b/pkgs/development/python-modules/codeowners/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    hash = "sha256-ZQVydXS2fbSDKj0NXkHA9+uA+IWO4nmW6FseBG+SZvg=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "poetry>=0.12" "poetry-core" \
> +      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api"
> +  '';

But they're required dependencies; they've just been renamed. We shouldn't remove them.

It'll be a footgun for anyone who comes along accidentally removing `poetry-core` and the build won't complain since we've removed the dep.
