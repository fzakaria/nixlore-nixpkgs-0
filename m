From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: Enable tests, add missing patch comments
Date: Mon, 15 Sep 2025 15:35:33 +0000
Message-ID: <443190.rc2349400884@nixpkgs.nixlore.dev>
In-Reply-To: <443190.patch.a31a53ecffd7@nixpkgs.nixlore.dev>
References: <443190@nixpkgs.nixlore.dev> <443190.patch.a31a53ecffd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443190#discussion_r2349400884
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -310,6 +310,13 @@ let
> [...]
>        passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +      # Increases the build time from ~5 to ~13 minutes
> +      passthru.tests.withChecks = finalAttrs.finalPackage.overrideAttrs (attrs: {
> +        doCheck = true;
> +        preCheck = ''
> +          patchShebangs util
> +        '';
> +      });

I don't see `doCheck = false` in the main derivation though; 
so doesn't building it by default do the checks as the test?
