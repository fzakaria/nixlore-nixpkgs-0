From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ufmt: cleanup, fix build
Date: Fri, 24 Oct 2025 15:19:02 +0000
Message-ID: <455249.rc2460993774@nixpkgs.nixlore.dev>
In-Reply-To: <455249.rc2460971920@nixpkgs.nixlore.dev>
References: <455249@nixpkgs.nixlore.dev> <455249.rc2460971920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455249#discussion_r2460993774
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufmt/default.nix b/pkgs/development/python-modules/ufmt/default.nix
> @@ -1,36 +1,49 @@
> [...]
>      hash = "sha256-oEvvXUju7qne3pCwnrckplMs0kBJavB669qieXJZPKw=";
>    };
>  
> +  # Broken since click was updated to 8.2.1 in https://github.com/NixOS/nixpkgs/pull/448189
> +  # TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_stderr'
> +  postPatch = ''
> +    substituteInPlace ufmt/tests/__init__.py \
> +      --replace-fail "from .cli import CliTest" ""

No, unfortunately, their test files layout is incompatible with pytest.
