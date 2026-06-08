From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 20:51:54 +0000
Message-ID: <525997.rc3376286985@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376286985
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fdp-scan/default.nix b/pkgs/development/python-modules/fdp-scan/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    runHook preInstall
> +    site="$out/lib/${python.libPrefix}/site-packages"
> +    mkdir -p "$site/fdp_scan_lib"
> +
> +    # Rust produces lib<name>.so on Linux and lib<name>.dylib on macOS.
> +    # Python extension modules always use the .so suffix even on macOS.
> +    local libext="${lib.optionalString stdenv.hostPlatform.isDarwin "dylib"}"
> +    libext="''${libext:-so}"

`local` is only valid inside a shell function; in a Nix `installPhase` script it will fail with `local: can only be used in a function`. Drop `local` here (or wrap this logic in a function). As a follow-up, consider using `stdenv.hostPlatform.extensions.sharedLibrary` to determine the produced library suffix rather than hand-rolling the Darwin/Linux switch.
