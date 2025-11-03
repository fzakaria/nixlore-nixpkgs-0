From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ocamlPackages.raven: init at 1.0.0_alpha2
Date: Mon, 03 Nov 2025 11:32:20 +0000
Message-ID: <445206.rc2486164923@nixpkgs.nixlore.dev>
In-Reply-To: <445206.rc2485965432@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev> <445206.rc2485965432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206#discussion_r2486164923
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/raven/rune.nix b/pkgs/development/ocaml-modules/raven/rune.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  inherit (raven) version src postUnpack;
> +
> +  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    (allow iokit-open)
> +    (allow file-read* (subpath "/System/Library/Extensions"))
> +    (allow mach-lookup (global-name "com.apple.MTLCompilerService"))
> +  '';

so basically this is for macOS sandboxing

it gives [additional permissions](https://github.com/NixOS/nix/blob/2d83bc6b83763290e9bbf556209927ba469956aa/src/libstore/unix/build/darwin-derivation-builder.cc#L43) to for darwin builder to access paths under `/System/Library/Extensions` and allow access to [Apple's GPU code compiler](https://macosbin.com/bin/mtlcompilerservice) as [rune uses it](https://github.com/raven-ml/raven/tree/main/rune/lib-jit/backends/metal)
