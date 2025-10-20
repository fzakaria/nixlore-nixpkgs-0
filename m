From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rendercanvas: init at 2.2.1, python3Packages.wgpu-py: 0.23.0 -> 0.25.0
Date: Mon, 20 Oct 2025 18:51:01 +0000
Message-ID: <448620.rc2445836386@nixpkgs.nixlore.dev>
In-Reply-To: <448620.patch.cd6b9e73c542@nixpkgs.nixlore.dev>
References: <448620@nixpkgs.nixlore.dev> <448620.patch.cd6b9e73c542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448620#discussion_r2445836386
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wgpu-py/default.nix b/pkgs/development/python-modules/wgpu-py/default.nix
> @@ -145,5 +143,18 @@ buildPythonPackage rec {
> [...]
> +    #   dx12 support not compiled in
> +    #   gl support not compiled in
> +    #   webgpu support not compiled in
> +    #
> +    # Since v0.25.0, the tests fail on all platforms under sandbox with the error message above.
> +    # As the tests are always entirely skipped on Linux, Hydra can provide builds for Linux anyway,
> +    # but we cannot do so for Darwin.
> +    hydraPlatforms = lib.platforms.linux;

Hydra doesn't sandbox darwin builds, so this can be removed
