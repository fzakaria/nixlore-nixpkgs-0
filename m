From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 21:21:46 +0000
Message-ID: <525997.rc3376438825@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3376286928@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3376286928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376438825
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    runHook preInstall
> +    site="$out/lib/${python.libPrefix}/site-packages"
> +    mkdir -p "$site/prototext_codec_lib"
> +
> +    # Rust produces lib<name>.so on Linux and lib<name>.dylib on macOS.
> +    # Python extension modules always use the .so suffix even on macOS.
> +    local libext="${lib.optionalString stdenv.hostPlatform.isDarwin "dylib"}"
> +    libext="''${libext:-so}"

Fixed. Replaced the local libext shell variable with a pure Nix interpolation using stdenv.hostPlatform.extensions.sharedLibrary, which evaluates to .so on Linux and .dylib on macOS at evaluation time. The local declaration and the runtime shell switch are gone entirely.
