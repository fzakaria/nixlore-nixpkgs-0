From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caelestia-shell, caelestia-cli: init at 2.3.0
Date: Fri, 14 Aug 2026 16:21:33 +0000
Message-ID: <552624.rc3785479009@nixpkgs.nixlore.dev>
In-Reply-To: <552624.patch.3ae3aa0d37d0@nixpkgs.nixlore.dev>
References: <552624@nixpkgs.nixlore.dev> <552624.patch.3ae3aa0d37d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552624#discussion_r3785479009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caelestia-cli/package.nix b/pkgs/by-name/ca/caelestia-cli/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  postPatch = ''
> +    substituteInPlace src/caelestia/subcommands/shell.py \
> +        --replace-fail '"qs", "-c", "caelestia"' '"caelestia-shell"'
> +    substituteInPlace src/caelestia/subcommands/screenshot.py \
> +        --replace-fail '"qs", "-c", "caelestia"' '"caelestia-shell"'

```suggestion
    substituteInPlace src/caelestia/subcommands/{shell.py,screenshot.py} \
        --replace-fail '"qs", "-c", "caelestia"' '"caelestia-shell"'
```
