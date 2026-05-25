From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.submitit: cleanup, skip failing test on darwin
Date: Mon, 25 May 2026 21:28:43 +0000
Message-ID: <524088.rc3300019458@nixpkgs.nixlore.dev>
In-Reply-To: <524088.rc3299910176@nixpkgs.nixlore.dev>
References: <524088@nixpkgs.nixlore.dev> <524088.rc3299910176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524088#discussion_r3300019458
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/submitit/default.nix b/pkgs/development/python-modules/submitit/default.nix
> @@ -40,13 +48,18 @@ buildPythonPackage rec {
>    disabledTests = [
>      # These tests are broken
>      "test_setup"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Fails in the sandbox:
> +    #   AssertionError: Should have resumed from a checkpoint

It only fails when I enable the darwin sandbox.
