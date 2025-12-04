From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.http2-tls: fix build, unmark broken
Date: Thu, 04 Dec 2025 11:02:03 +0000
Message-ID: <467550.rc2588575487@nixpkgs.nixlore.dev>
In-Reply-To: <467550.patch.75bdc641bc38@nixpkgs.nixlore.dev>
References: <467550@nixpkgs.nixlore.dev> <467550.patch.75bdc641bc38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467550#discussion_r2588575487
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3032,6 +3032,19 @@ with haskellLib;
> [...]
> +  # Tests fail with duplicate IsLabel instance error
> +  # Doesn't compile on darwin
> +  grapesy =
> +    lib.warnIf (lib.versionAtLeast self.tls.version "2.1.10")
> +      "haskellPackages.grapesy: platforms override can potentially be removed"
> +      (overrideCabal {
> +        platforms = lib.platforms.linux;
> +      } (dontCheck (doJailbreak super.grapesy)));

I don't understand what you did here. I never tested building `grapesy` on darwin, because `tls` already fails to build. There is no point in adding any platforms here - we just can't verify any of this for darwin right now.

Also the warning was supposed to be on the `tls = self.tls_2_1_12;` override, because that will just stick with us forever without a warning.
