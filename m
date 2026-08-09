From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prefab-ui: init at 0.19.1
Date: Sun, 09 Aug 2026 20:12:28 +0000
Message-ID: <510123.rc3745092049@nixpkgs.nixlore.dev>
In-Reply-To: <510123.patch.8d8cdf8cfe09@nixpkgs.nixlore.dev>
References: <510123@nixpkgs.nixlore.dev> <510123.patch.8d8cdf8cfe09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510123#discussion_r3745092049
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefab-ui/default.nix b/pkgs/development/python-modules/prefab-ui/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    substituteInPlace src/prefab_ui/cli/cli.py \
> +      --replace-fail "app.command(dev_app)" ""
> +
> +    substituteInPlace src/prefab_ui/sandbox/_pyodide.py \
> +      tests/test_generative.py \
> +      tests/test_sandbox.py \
> +      --replace-fail 'import shutil' 'import pathlib' \
> +      --replace-fail 'shutil.which("deno")' 'pathlib.Path("${lib.getExe deno}")'

`shutil.which` returns a `str`
```suggestion
      --replace-fail 'shutil.which("deno")' '"${lib.getExe deno}"'
```
