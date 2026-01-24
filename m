From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] brotab: 1.4.2 -> 1.5.0
Date: Sat, 24 Jan 2026 18:26:06 +0000
Message-ID: <483416.rc2724468416@nixpkgs.nixlore.dev>
In-Reply-To: <483416.patch.d5588763c0ab@nixpkgs.nixlore.dev>
References: <483416@nixpkgs.nixlore.dev> <483416.patch.d5588763c0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483416#discussion_r2724468416
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brotab/package.nix b/pkgs/by-name/br/brotab/package.nix
> @@ -34,14 +24,28 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    "requests"
> +    "werkzeug"
> +    "setuptools"
> +  ];
> +
> +  postInstall = ''
> +    substituteInPlace $out/config/*json \
> +      --replace-fail '$PWD/brotab_mediator.py' $out/bin/brotab

```suggestion
      --replace-fail '$PWD/brotab_mediator.py' $out/bin/bt_mediator
```
