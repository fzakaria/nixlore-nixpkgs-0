From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: 0.2.20240718-145624+f4e9df48 -> 0.2.20250521-115337+25ed6ac4
Date: Mon, 29 Dec 2025 13:21:37 +0000
Message-ID: <459586.rc2650959176@nixpkgs.nixlore.dev>
In-Reply-To: <459586.patch.edfdc195ddac@nixpkgs.nixlore.dev>
References: <459586@nixpkgs.nixlore.dev> <459586.patch.edfdc195ddac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459586#discussion_r2650959176
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sapling/package.nix b/pkgs/by-name/sa/sapling/package.nix
> @@ -162,26 +159,29 @@ python311Packages.buildPythonApplication {
> [...]
>    '';
>  
> -  # Expose isl to nix repl as sapling.isl.
> -  passthru.isl = isl;
> +  passthru = {
> +    # Expose isl to nix repl as sapling.isl.
> +    isl = isl;
> +    updateScript = ./update.sh;

Can we use nix-update instead? It should handle updating the source, yarn deps, cargo lockfiles out of the box.

I see `update.sh` also installs rust nightly, it seems a bit overkill and I'm not sure if it messes up user environments. I've ran it once and it worked, since it's mainly for development, I don't have a big problem with the current approach.
```suggestion
    updateScript = nix-update-script { };
```
