From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ratarmount: 1.1.2 -> 1.2.1
Date: Sun, 14 Dec 2025 12:11:30 +0000
Message-ID: <453694.rc2616992771@nixpkgs.nixlore.dev>
In-Reply-To: <453694.rc2616899024@nixpkgs.nixlore.dev>
References: <453694@nixpkgs.nixlore.dev> <453694.rc2616899024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453694#discussion_r2616992771
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ratarmountcore/default.nix b/pkgs/development/python-modules/ratarmountcore/default.nix
> @@ -19,21 +19,27 @@
> [...]
>    };
>  
>    sourceRoot = "${src.name}/core";
>  
> +  postPatch = ''
> +    substituteInPlace tests/test_AutoMountLayer.py \
> +      --replace-fail 'f"tests/{name}.tgz.tgz.gz"' 'os.path.join(os.path.dirname(__file__), f"../../tests/{name}.tgz.tgz.gz")' \
> +      --replace-fail 'copy_test_file("tests/double-compressed-nested-tar.tgz.tgz")' 'copy_test_file(os.path.join(os.path.dirname(__file__), "../../tests/double-compressed-nested-tar.tgz.tgz"))'

```
ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/tmpjnfv2i4y/triple-compressed-nested-tar.tgz.tgz.gz
```
The current directory does not appear to be core and its subdirectories.
