From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:54:54 +0000
Message-ID: <525997.rc3378226311@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3373733956@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3373733956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378226311
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fdp-scan/default.nix b/pkgs/development/python-modules/fdp-scan/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    # Rust produces lib<name>.so on Linux and lib<name>.dylib on macOS.
> +    # Python extension modules always use the .so suffix even on macOS.
> +    local libext="${lib.optionalString stdenv.hostPlatform.isDarwin "dylib"}"
> +    libext="''${libext:-so}"
> +
> +    cp "target/release/libfdp_scan_lib.$libext" \
> +       "$site/fdp_scan_lib/fdp_scan_lib.so"

Already fixed in an earlier iteration — the build now uses `-p fdp_scan_lib` which matches the installed artifact `libfdp_scan_lib.so`. The build passes in CI confirming the names align.
