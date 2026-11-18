From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiddl: init at 3.4.4
Date: Wed, 18 Nov 2026 09:56:01 +0000
Message-ID: <574197.rc4612007281@nixpkgs.nixlore.dev>
In-Reply-To: <574197.patch.ba9e28c3df2c@nixpkgs.nixlore.dev>
References: <574197@nixpkgs.nixlore.dev> <574197.patch.ba9e28c3df2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574197#discussion_r4612007281
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiddl/package.nix b/pkgs/by-name/ti/tiddl/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    repo = "tiddl";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-wwcdGGIyBhybToHPw+6G+sMZwtJiTOHpYQpqt2MrKtE=";
> +  };
> +
> +  pyproject = true;
> +  pythonImportsCheck = "tiddl";
> +  build-system = [ python3Packages.uv ];

```suggestion
  build-system = [ python3Packages.setuptools ];
```

This is intended to match the upstream `build-system` in `pyproject.toml`, so it should be `setuptools` in this case (`wheel` can usually be omitted). What each of the `buildPython*` arguments mean is also well documented here: https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters.
