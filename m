From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter-zeek: init at 0.2.9; zeekscript: update, unbreak, modernize
Date: Thu, 02 Oct 2025 07:22:58 +0000
Message-ID: <447878.rc2397432453@nixpkgs.nixlore.dev>
In-Reply-To: <447878.patch.cf01a2caf854@nixpkgs.nixlore.dev>
References: <447878@nixpkgs.nixlore.dev> <447878.patch.cf01a2caf854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447878#discussion_r2397432453
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeekscript/package.nix b/pkgs/by-name/ze/zeekscript/package.nix
> @@ -1,46 +1,50 @@
> [...]
> +    repo = "zeekscript";
> +    rev = "f0fa5746633a709759a94695fcc81b43feb8e2d9";
> +    hash = "sha256-g4Iv9xw6Owuqi+UudRzWatK09mjNDWdp0cBvH7iuV+U=";
>    };
>  
>    postPatch = ''
> -    sed -i '/name = "zeekscript"/a version = "${version}"' pyproject.toml
> +    substituteInPlace pyproject.toml --replace-fail 'addopts = "--cov --cov-report html --cov-report term"' 'addopts = ""'

`pytest-cov-stub` in `nativeCheckInputs` could help with the coverage.
