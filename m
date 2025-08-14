From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] music-assistant: 2.5.2 -> 2.5.5
Date: Thu, 14 Aug 2025 07:56:40 +0000
Message-ID: <428158.rc2275794638@nixpkgs.nixlore.dev>
In-Reply-To: <428158.patch.e8809a8f5f64@nixpkgs.nixlore.dev>
References: <428158@nixpkgs.nixlore.dev> <428158.patch.e8809a8f5f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428158#discussion_r2275794638
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -I nixpkgs=./. -i python3 -p "music-assistant.python.withPackages (ps: music-assistant.dependencies ++ (with ps; [ jinja2 packaging ]))" -p pyright ruff isort
> +#!nix-shell -I nixpkgs=./. -i python3 -p "music-assistant.python.withPackages (ps: music-assistant.dependencies ++ (with ps; [ jinja2 packaging ]))" -p nixfmt pyright ruff isort

`nixfmt` was removed on purpose from update scripts' shebangs in https://github.com/NixOS/nixpkgs/commit/b68cc636d3d150925699486e3122a1d8da4e4984. This is expected to be available via nixpkgs' nix-shell environment / treefmt configuration instead.

Removed again in #433588.
