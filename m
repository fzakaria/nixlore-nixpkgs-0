From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastcan: init at 0.5.0
Date: Tue, 16 Dec 2025 14:19:23 +0000
Message-ID: <471049.rc2623476234@nixpkgs.nixlore.dev>
In-Reply-To: <471049.rc2623287796@nixpkgs.nixlore.dev>
References: <471049@nixpkgs.nixlore.dev> <471049.rc2623287796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471049#discussion_r2623476234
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

Seems like removing the `fastcan` directory doesn't work, as the test files are located inside `fastcan` directory so likely I would have to copy those outside of `fastcan` directory may be to a separate folder named `tests` and then remove `fastcan` directory or just switch to `$out` path [c.f](https://github.com/NixOS/nixpkgs/pull/471049#issuecomment-3660700603)
```
  preCheck = ''
    rm -rf fastcan
  '';
```
