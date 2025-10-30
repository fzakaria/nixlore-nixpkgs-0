From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gst-python: disable tests on darwin
Date: Thu, 30 Oct 2025 19:27:34 +0000
Message-ID: <456547.rc2479275243@nixpkgs.nixlore.dev>
In-Reply-To: <456547.rc2478191194@nixpkgs.nixlore.dev>
References: <456547@nixpkgs.nixlore.dev> <456547.rc2478191194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456547#discussion_r2479275243
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -80,11 +76,26 @@ buildPythonPackage rec {
> [...]
> -  # TODO: Meson setup hook does not like buildPythonPackage
> -  # https://github.com/NixOS/nixpkgs/issues/47390
> -  installCheckPhase = "meson test --print-errorlogs";
> +  # Tests are very flaky on Darwin.
> +  # See: https://github.com/NixOS/nixpkgs/issues/454955
> +  #
> +  # Also disable tests when cross-compiling.
> +  doCheck = !stdenv.hostPlatform.isDarwin && stdenv.buildPlatform.canExecute stdenv.hostPlatform;

OK. `with lib;` was removed in #448371.
