From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaml-merge: Fix running the cross-compiled script
Date: Mon, 18 Aug 2025 15:46:01 +0000
Message-ID: <434308.rc2282789033@nixpkgs.nixlore.dev>
In-Reply-To: <434308.patch.314d9b4fa798@nixpkgs.nixlore.dev>
References: <434308@nixpkgs.nixlore.dev> <434308.patch.314d9b4fa798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434308#discussion_r2282789033
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaml-merge/package.nix b/pkgs/by-name/ya/yaml-merge/package.nix
> @@ -17,7 +17,11 @@ stdenv.mkDerivation {
>    };
>  
>    pythonPath = with python3Packages; [ pyyaml ];
> -  nativeBuildInputs = with python3Packages; [ wrapPython ];
> +  nativeBuildInputs = [
> +    # Not `python3Packages.wrapPython` to workaround `python3Packages.wrapPython.__spliced.buildHost` having the wrong `pythonHost`
> +    # See https://github.com/NixOS/nixpkgs/issues/434307
> +    (python3Packages.wrapPython.__spliced.hostTarget or python3Packages.wrapPython)

Perhaps?

```suggestion
    pkgsHostTarget.python3Packages.wrapPython
```
