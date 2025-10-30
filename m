From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gst-python: disable tests on darwin
Date: Thu, 30 Oct 2025 13:48:59 +0000
Message-ID: <456547.rc2478193002@nixpkgs.nixlore.dev>
In-Reply-To: <456547.patch.db781ef3e131@nixpkgs.nixlore.dev>
References: <456547@nixpkgs.nixlore.dev> <456547.patch.db781ef3e131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456547#discussion_r2478193002
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -80,11 +76,26 @@ buildPythonPackage rec {
> [...]
> +    # NB: We need to use `doInstallCheck` here because `buildPythonPackage`
> +    # renames `doCheck` to `doInstallCheck`.
> +    (lib.mesonEnable "tests" gst-python.doInstallCheck)
>    ];
>  
> -  # TODO: Meson setup hook does not like buildPythonPackage
> -  # https://github.com/NixOS/nixpkgs/issues/47390
> -  installCheckPhase = "meson test --print-errorlogs";

This change is great but I think it should be decoupled from the main change of the PR, in a prior commit.
