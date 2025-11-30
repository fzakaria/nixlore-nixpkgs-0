From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Sun, 30 Nov 2025 15:29:51 +0000
Message-ID: <461756.rc2573941709@nixpkgs.nixlore.dev>
In-Reply-To: <461756.rc2573937339@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev> <461756.rc2573937339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#discussion_r2573941709
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-nim-package.nix b/pkgs/build-support/build-nim-package.nix
> @@ -110,27 +108,25 @@ let
> [...]
> -          else
> +          #TODO: Remove at 26.11
> +          if requiredNimVersion == 2 then
> +            lib.warn "warning: requiredNimVersion is deprecated and will be removed in a future release; please update your package to remove this."
> +          else if requiredNimVersion then
>              throw "requiredNimVersion ${toString requiredNimVersion} is not valid"
> +          else
> +            { }

or you could just set the default to 2 with `requiredNimVersion ? 2`...  either way I prefer this wording on the eval warning and error message
