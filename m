From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.phart: init at 1.1.4
Date: Sun, 19 Oct 2025 19:39:55 +0000
Message-ID: <446370.rc2443459599@nixpkgs.nixlore.dev>
In-Reply-To: <446370.patch.873d2209f99a@nixpkgs.nixlore.dev>
References: <446370@nixpkgs.nixlore.dev> <446370.patch.873d2209f99a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446370#discussion_r2443459599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phart/default.nix b/pkgs/development/python-modules/phart/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    # pythonRelaxDeps = true; didn't work
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'hatchling==1.26.3' 'hatchling'
> +
> +    # This line makes the cli tool not work, removing it fixes it
> +    substituteInPlace src/phart/cli.py \
> +      --replace-fail "renderer.options.use_ascii = args.ascii" ""
> +

```suggestion
    # pythonRelaxDeps = true; didn't work
    substituteInPlace pyproject.toml \
      --replace-fail 'hatchling==1.26.3' 'hatchling'

    # This line makes the cli tool not work, removing it fixes it
    substituteInPlace src/phart/cli.py \
      --replace-fail "renderer.options.use_ascii = args.ascii" ""
```
