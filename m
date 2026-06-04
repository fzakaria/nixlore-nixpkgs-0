From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arena: refactor
Date: Thu, 04 Jun 2026 22:36:50 +0000
Message-ID: <528129.rc3359284308@nixpkgs.nixlore.dev>
In-Reply-To: <528129.patch.5c32d0a6b36a@nixpkgs.nixlore.dev>
References: <528129@nixpkgs.nixlore.dev> <528129.patch.5c32d0a6b36a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528129#discussion_r3359284308
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arena/package.nix b/pkgs/by-name/ar/arena/package.nix
> @@ -16,83 +16,83 @@
> [...]
> -  '';
> +      # Remove executable bits from data files. This matters for the find command
> +      # we'll use below to find all bundled engines.
> +      chmod -x $out/lib/arena-${finalAttrs.version}/Engines/*/*.{txt,bin,bmp,zip}
> +    '';
>  
> -  dontStrip = true;
> +    buildPhase = ''

can we add `runHook {pre,post}Build`?
