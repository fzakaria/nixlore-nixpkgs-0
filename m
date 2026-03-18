From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.unsloth: 2025.9.4 -> 2026.2.1
Date: Wed, 18 Mar 2026 16:47:46 +0000
Message-ID: <495958.rc2954836255@nixpkgs.nixlore.dev>
In-Reply-To: <495958.patch.b688d8f45544@nixpkgs.nixlore.dev>
References: <495958@nixpkgs.nixlore.dev> <495958.patch.b688d8f45544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495958#discussion_r2954836255
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -53,16 +53,22 @@ in
> [...]
>      inherit version;
> -    hash = "sha256-Vq47dKdOyRm+sQmGkfEQ8vM1A1Xq7NwqyE2NGhgyK/s=";
> +    hash = "sha256-z9FbMdzs08A2jgD/GLSlZGVRpIw+qjCmpkAeK/Di/7A=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'requires = ["setuptools==80.9.0", "setuptools-scm==9.2.0"]' \

```suggestion
      --replace-fail 'requires = ["setuptools==80.9.0", "setuptools-scm==9.2.0"]' \
```
