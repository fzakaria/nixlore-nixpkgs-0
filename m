From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: Enable tests, add missing patch comments
Date: Mon, 15 Sep 2025 17:02:33 +0000
Message-ID: <443190.rc2349611576@nixpkgs.nixlore.dev>
In-Reply-To: <443190.rc2349400884@nixpkgs.nixlore.dev>
References: <443190@nixpkgs.nixlore.dev> <443190.rc2349400884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443190#discussion_r2349611576
X-GitHub-Login: emilazy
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

OpenSSL is only part of `stdenv` on Darwin and LLVM is far more of a serial bottleneck there. If these tests pass in the sandbox I’m fine enabling them in the main derivation.
