From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: 3.9.2 -> 3.12.0
Date: Mon, 30 Mar 2026 10:29:57 +0000
Message-ID: <495881.rc3008926461@nixpkgs.nixlore.dev>
In-Reply-To: <495881.patch.17ad49d0da34@nixpkgs.nixlore.dev>
References: <495881@nixpkgs.nixlore.dev> <495881.patch.17ad49d0da34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495881#discussion_r3008926461
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -11,18 +12,26 @@
> [...]
> +    hash = "sha256-HjXEoLrjmf4ZfBm6/7f5SJzH7nHSKiMOOMRVrYW0vKY=";
>    };
>  
>    frontend = callPackage (import ./mealie-frontend.nix src version) { };
>  
>    pythonpkgs = python3Packages;
>    python = pythonpkgs.python;
> +  pyhumps38 = python3Packages.pyhumps.overrideAttrs (oldAttrs: {

I think this is broken (see [this log](https://hydra.nixos.org/build/325237009/nixlog/1)).

Also, I believe you _should_ be using `packageOverrides` to make sure not to end up with two different `pyhumps` packages.
