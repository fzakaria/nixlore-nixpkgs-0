From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gst-python: disable tests on darwin
Date: Thu, 30 Oct 2025 17:06:29 +0000
Message-ID: <456547.rc2478880741@nixpkgs.nixlore.dev>
In-Reply-To: <456547.rc2478191194@nixpkgs.nixlore.dev>
References: <456547@nixpkgs.nixlore.dev> <456547.rc2478191194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456547#discussion_r2478880741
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

This was your idea? I don't know a lot about cross. If there's a subset of this PR you're willing to merge, let me know.

https://github.com/NixOS/nixpkgs/pull/431181/files#diff-20b4fe29f32546130ecfde66c9b8eee1b686f41edf317c8781625a77561f2ac7R76
