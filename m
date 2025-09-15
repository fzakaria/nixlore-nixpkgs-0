From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: Enable tests, add missing patch comments
Date: Mon, 15 Sep 2025 15:40:43 +0000
Message-ID: <443190.rc2349413620@nixpkgs.nixlore.dev>
In-Reply-To: <443190.rc2349400884@nixpkgs.nixlore.dev>
References: <443190@nixpkgs.nixlore.dev> <443190.rc2349400884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443190#discussion_r2349413620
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

Is it :
> Could in theory also enable the tests for all builds, but it makes the build take a lot longer (13 instead of 5 minutes for the default version on my machine)

We run tests not for every build variant?
