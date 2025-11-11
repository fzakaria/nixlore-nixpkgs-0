From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frida-tools: 14.4.5 -> 14.5.0
Date: Tue, 11 Nov 2025 14:09:04 +0000
Message-ID: <459478.rc2514380690@nixpkgs.nixlore.dev>
In-Reply-To: <459478.patch.b42127bb5324@nixpkgs.nixlore.dev>
References: <459478@nixpkgs.nixlore.dev> <459478.patch.b42127bb5324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459478#discussion_r2514380690
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frida-tools/package.nix b/pkgs/by-name/fr/frida-tools/package.nix
> @@ -6,12 +6,13 @@
> [...]
> +  version = "14.5.0";
>    format = "pyproject";
>  
>    src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-sId91KB2qLasJHsfrS6Nfqctn0kCPS6ieNwtfheai8M=";
> +    inherit version;
> +    pname = lib.replaceString "-" "_" pname;

Can confirm fetching with the dash does not work for this version but that they refer to the same package on pypi.

Nit: At this point just change it to `pname = "frida_tools";`, there is no typing to be saved and also no reason to so strongly tie the fetch pname to the actual package name.
