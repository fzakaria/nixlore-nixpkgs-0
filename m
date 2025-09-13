From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phanpy: init at 2025.07.18.3f4b1a6
Date: Sat, 13 Sep 2025 21:31:36 +0000
Message-ID: <436823.rc2346965551@nixpkgs.nixlore.dev>
In-Reply-To: <436823.rc2298676518@nixpkgs.nixlore.dev>
References: <436823@nixpkgs.nixlore.dev> <436823.rc2298676518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436823#discussion_r2346965551
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phanpy/package.nix b/pkgs/by-name/ph/phanpy/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "${finalAttrs.version}";
> +    hash = "sha256-0OkH/XojM0W2oun797sNJqFrxNqFau1P+NECxCrib20=";
> +  };
> +
> +  npmDepsHash = "sha256-2a+5G0ENpjOvw+TuxEJrkabAB3uoQnaBQc7Nek7a/dw=";
> +
> +  preBuild = lib.optionalString (conf != null) ''
> +    ${writeText ".env" conf}

I won't test this, but I think that the link you commented should appear in the Nix file, near the `conf` argument of the package. Additionally, it'd be much nicer if this was an attribute set.
