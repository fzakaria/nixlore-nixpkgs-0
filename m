From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastcan: init at 0.5.0
Date: Tue, 16 Dec 2025 14:34:06 +0000
Message-ID: <471049.rc2623538422@nixpkgs.nixlore.dev>
In-Reply-To: <471049.rc2623287796@nixpkgs.nixlore.dev>
References: <471049@nixpkgs.nixlore.dev> <471049.rc2623287796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471049#discussion_r2623538422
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

I think there are still potential issue with it, because there are 2 test folders inside the the fastcan directory:
```
fastcan/narx/tests
fastcan/tests
```
I believe I would have to first move them to a separate `tests` folder outside `fastcan` and then remove `fastcan` which likely might work.
