From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-oneapi-toolkit: init at 2026.0.0.198, replace intel-oneapi.{base,hpc}
Date: Tue, 05 May 2026 08:21:24 +0000
Message-ID: <516662.rc3186967774@nixpkgs.nixlore.dev>
In-Reply-To: <516662.patch.1756b3228c12@nixpkgs.nixlore.dev>
References: <516662@nixpkgs.nixlore.dev> <516662.patch.1756b3228c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516662#discussion_r3186967774
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
> @@ -0,0 +1,343 @@
> [...]
> +        sed -i "s|url = \".*\";|url = \"$url\";|" "$file"
> +        sed -i "s|hash = \".*\";|hash = \"$hash\";|" "$file"
> +      '';
> +    });
> +
> +  # Figured out by looking at autoPatchelfHook failure output
> +  depsByComponent = rec {
> +    advisor = [

I don't think it's a part of the installation anymore. We should probably package it separately.
