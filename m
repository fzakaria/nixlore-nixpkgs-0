From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rst2pdf: fix build failure
Date: Wed, 13 Aug 2025 02:37:32 +0000
Message-ID: <433143.rc2271931228@nixpkgs.nixlore.dev>
In-Reply-To: <433143.patch.b1a40db764bd@nixpkgs.nixlore.dev>
References: <433143@nixpkgs.nixlore.dev> <433143.patch.b1a40db764bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433143#discussion_r2271931228
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rst2pdf/default.nix b/pkgs/development/python-modules/rst2pdf/default.nix
> @@ -30,6 +30,11 @@ buildPythonPackage rec {
>      hash = "sha256-P/6BbUsyda7iG4/90Isua+TXWQzYixifczy8aZbWN4Y=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'packaging~=24.0' 'packaging~=25.0'
> +  '';

```suggestion
  pythonRelaxDeps = [ "packaging" ];
```
