From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lazyjj: cleanup, 0.5.0 -> 0.6.0
Date: Wed, 10 Sep 2025 06:36:56 +0000
Message-ID: <441579.rc2335705784@nixpkgs.nixlore.dev>
In-Reply-To: <441579.rc2334882505@nixpkgs.nixlore.dev>
References: <441579@nixpkgs.nixlore.dev> <441579.rc2334882505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441579#discussion_r2335705784
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyjj/package.nix b/pkgs/by-name/la/lazyjj/package.nix
> @@ -1,41 +1,51 @@
> [...]
> -
> -  passthru.tests.version = testers.testVersion { package = lazyjj; };
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";
> +  # TODO: re-enable when updating to the next stable version
> +  doInstallCheck = false;

What I am (was actually) disabling here were **install** checks, which here consists in the `versionCheckHook`.
This test ensure that the output of `lazyjj --version` matches the `version` attribute of the package.
This could not work on `0.5.0-unstable-2025-09-09` as the CLI was simply printing `0.5.0`.

Anyway, I have now bumped the package to `0.6.0` and was able to re-enable the check.
