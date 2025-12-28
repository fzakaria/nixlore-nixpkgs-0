From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv{,-unwrapped,Scripts}: move to by-name
Date: Sun, 28 Dec 2025 08:30:13 +0000
Message-ID: <474601.rc2649558276@nixpkgs.nixlore.dev>
In-Reply-To: <474601.patch.58c1eb6eae88@nixpkgs.nixlore.dev>
References: <474601@nixpkgs.nixlore.dev> <474601.patch.58c1eb6eae88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474601#discussion_r2649558276
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11431,14 +11426,7 @@ with pkgs;
> [...]
> -    stdenv = if stdenv.hostPlatform.isDarwin then swiftPackages.stdenv else stdenv;
> -  };
> -
> -  # Wrap avoiding rebuild
> -  mpv = mpv-unwrapped.wrapper { mpv = mpv-unwrapped; };
> -
> -  mpvScripts = mpv-unwrapped.scripts;
> +  mpvScripts = callPackage ../by-name/mp/mpv/scripts.nix;

```suggestion
  mpvScripts = callPackage ../by-name/mp/mpv/scripts.nix { };
```
