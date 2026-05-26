From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mycli: 1.44.2 -> 2.20.0
Date: Tue, 26 May 2026 16:58:21 +0000
Message-ID: <522107.rc3305480133@nixpkgs.nixlore.dev>
In-Reply-To: <522107.patch.80398a84a276@nixpkgs.nixlore.dev>
References: <522107@nixpkgs.nixlore.dev> <522107.patch.80398a84a276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522107#discussion_r3305480133
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickdc/default.nix b/pkgs/development/python-modules/clickdc/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeCheckInputs = [
> +    pydantic
> +    pytestCheckHook
> +  ];
> +
> +  # Tests are incompatible with the current click version in nixpkgs
> +  # (CliRunner.__init__() got an unexpected keyword argument 'mix_stderr')
> +  doCheck = false;

Could you update this comment to say which version of `click` we need?

Bonus points if you write an assertion that reminds us to remove this once we have a new enough version of click.
