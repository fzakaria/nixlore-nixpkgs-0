From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nexusrpc: Enable `checkPhase`
Date: Tue, 17 Feb 2026 00:23:33 +0000
Message-ID: <489085.rc2814473043@nixpkgs.nixlore.dev>
In-Reply-To: <489085.patch.2e2dab644e89@nixpkgs.nixlore.dev>
References: <489085@nixpkgs.nixlore.dev> <489085.patch.2e2dab644e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489085#discussion_r2814473043
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nexusrpc/default.nix b/pkgs/development/python-modules/nexusrpc/default.nix
> @@ -20,6 +23,12 @@ buildPythonPackage rec {
>      fetchSubmodules = true;
>    };
>  
> +  postPatch = ''
> +    # Patch out uv and run tests directly
> +    substituteInPlace tests/test_type_errors.py \
> +      --replace-fail '["uv", "run", "pyright",' '["${lib.getExe pyright}",'

```suggestion
      --replace-fail '["uv", "run", "pyright",' '["pyright",'
```

Otherwise it gives you the pyright from hostPlatform rather than buildPlatform as the one from nativeCheckInputs (cross compilation and splicing shenanigans)
