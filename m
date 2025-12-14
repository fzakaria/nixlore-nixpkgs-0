From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ratarmount: 1.1.2 -> 1.2.1
Date: Sun, 14 Dec 2025 10:18:52 +0000
Message-ID: <453694.rc2616899024@nixpkgs.nixlore.dev>
In-Reply-To: <453694.patch.f8f0b047d5dc@nixpkgs.nixlore.dev>
References: <453694@nixpkgs.nixlore.dev> <453694.patch.f8f0b047d5dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453694#discussion_r2616899024
X-GitHub-Login: mxmlnkn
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

Cool to see that you found a way to work around the problem!

But I don't understand why this happens in the first place. `copy_test_file` is a helper to avoid exactly that problem. It tests all parent folders up to 3 levels for the `tests` folder so that the tests can be run with almost any sane current working directory. Furthermore, all other tests use the same logic, so it makes even less sense to me that only `test_AutoMountLayer.py` would fail. And of course, all tests run fine in my CI (and were never quite intended to be run on the target systems).
