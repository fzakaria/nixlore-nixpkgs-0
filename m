From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: Enable tests, add missing patch comments
Date: Mon, 15 Sep 2025 15:44:06 +0000
Message-ID: <443190.rc2349422977@nixpkgs.nixlore.dev>
In-Reply-To: <443190.rc2349400884@nixpkgs.nixlore.dev>
References: <443190@nixpkgs.nixlore.dev> <443190.rc2349400884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443190#discussion_r2349422977
X-GitHub-Login: infinisil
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

Yeah indeed, it's true by default for `buildPythonPackage`, although it's kind of more `doInstallCheck` there.

> What's the difference between setting doCheck and the approach here in tests for my edification?

It avoids having to run the tests (which almost triple the build time) when doing stdenv rebuilds, while still running the tests in ofborg PRs and allowing to run them on demand. Not a big fan of doing this tbh, but we can still enable them always later if wanted.
