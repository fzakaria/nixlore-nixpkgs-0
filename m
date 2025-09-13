From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phanpy: init at 2025.07.18.3f4b1a6
Date: Sat, 13 Sep 2025 21:28:59 +0000
Message-ID: <436823.rc2346963770@nixpkgs.nixlore.dev>
In-Reply-To: <436823.patch.58d27c70f32e@nixpkgs.nixlore.dev>
References: <436823@nixpkgs.nixlore.dev> <436823.patch.58d27c70f32e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436823#discussion_r2346963770
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phanpy/package.nix b/pkgs/by-name/ph/phanpy/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  preBuild = lib.optionalString (conf != null) ''
> +    ${writeText ".env" conf}
> +  '';
> +
> +  installPhase = ''
> +    cp -ar dist $out
> +  '';

Please add `{pre,post}Install` hooks.
