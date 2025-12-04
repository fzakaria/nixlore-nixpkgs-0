From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools-rust: fix cross build for all `setuptools-rust` based packages
Date: Thu, 04 Dec 2025 15:22:16 +0000
Message-ID: <467817.rc2589511922@nixpkgs.nixlore.dev>
In-Reply-To: <467817.patch.e65630386777@nixpkgs.nixlore.dev>
References: <467817@nixpkgs.nixlore.dev> <467817.patch.e65630386777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467817#discussion_r2589511922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -442,19 +442,9 @@ in
> [...]
> -        cargoLinkerVar = stdenv.hostPlatform.rust.cargoEnvVarTarget;
> -        targetLinker = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
> -      };
> -    } ./setuptools-rust-hook.sh
> -  ) { };
> +  # kept for backward compatibility only
> +  # hook now lives in setuptools-rust and is automatically propagated
> +  setuptoolsRustBuildHook = setuptools-rust;

Should we warn here?
