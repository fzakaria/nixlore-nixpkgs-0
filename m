From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wahay: init at 0.2
Date: Wed, 30 Jul 2025 10:19:48 +0000
Message-ID: <429517.rc2242181072@nixpkgs.nixlore.dev>
In-Reply-To: <429517.patch.f3245b67d085@nixpkgs.nixlore.dev>
References: <429517@nixpkgs.nixlore.dev> <429517.patch.f3245b67d085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429517#discussion_r2242181072
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wahay/package.nix b/pkgs/by-name/wa/wahay/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    gnumake
> +    git
> +    rubyPackages.sass
> +  ];

```suggestion
    rubyPackages.sass
  ];
  
  postPatch = ''
    # Avoid Git invocation
    sed -E -i '/^(TAG|GIT(_SHORT)?)_VERSION\s*:=/d' \
      Makefile
  '';
```
