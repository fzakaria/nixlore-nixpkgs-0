From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmk-cli: init at 0.4.1
Date: Sat, 21 Mar 2026 12:17:28 +0000
Message-ID: <501923.rc2969520574@nixpkgs.nixlore.dev>
In-Reply-To: <501923@nixpkgs.nixlore.dev>
References: <501923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501923#discussion_r2969520574
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zm/zmk-cli/package.nix b/pkgs/by-name/zm/zmk-cli/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  # typer<0.22.0,>=0.21.0 not satisfied by version 0.24.0
> +  pythonRelaxDeps = true;
> +
> +  postPatch = ''
> +    cat ./zmk/repo.py
> +    substituteInPlace ./zmk/repo.py --replace-fail \
> +      '[sys.executable, "-m", "west", *args]' \
> +      '["${python3Packages.west}/bin/west", *args]'

The package calls `west` using `python3 -m west ...` internally.

I did not find a better way to make it work, but feel free to suggest a better alternative.
