From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastcan: init at 0.5.0
Date: Tue, 16 Dec 2025 13:49:18 +0000
Message-ID: <471049.rc2623359277@nixpkgs.nixlore.dev>
In-Reply-To: <471049.rc2623287796@nixpkgs.nixlore.dev>
References: <471049@nixpkgs.nixlore.dev> <471049.rc2623287796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471049#discussion_r2623359277
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastcan/default.nix b/pkgs/development/python-modules/fastcan/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  pytestFlagsArray = [
> +    "-o cache_dir=$HOME/"
> +  ];

Thanks @GaetanLepage !

I can add it, actually I tried as you suggested earlier [c.f](https://github.com/NixOS/nixpkgs/compare/4247ebc927a65a1e577126bb21220298563be4bb..88c020ab547d0dc79303fb55e3916ad5ddbe1693). 

But I assume passing a `cache_dir` seems to be needed for `pytest` else it seems the  `nixpkgs-review` just keeps failing [c.f](https://github.com/NixOS/nixpkgs/pull/471049#issuecomment-3659095304) for darwin builds

```
  pytestFlagsArray = [
    "-o cache_dir=$HOME/"
  ];
```

Anyways let me try as you suggested once more.
