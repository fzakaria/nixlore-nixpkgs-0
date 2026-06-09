From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-core-unwrapped: refactor, add strictDeps, structuredAttrs
Date: Tue, 09 Jun 2026 20:20:56 +0000
Message-ID: <528139.rc3383603806@nixpkgs.nixlore.dev>
In-Reply-To: <528139.rc3359075517@nixpkgs.nixlore.dev>
References: <528139@nixpkgs.nixlore.dev> <528139.rc3359075517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528139#discussion_r3383603806
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-core-unwrapped/package.nix b/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
> @@ -39,263 +39,265 @@
> [...]
> +
> +      ${lib.optionalString withTeensyduino ''
> +        # Patch the Teensy loader binary
> +        patchelf --debug \
> +          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
> +          --set-rpath "${teensy_libpath}" \
> +          $out/share/arduino/hardware/tools/teensy{,_ports,_reboot,_restart,_serialmon}
> +      ''}

~~You can use `autoPatchelfHook` with `dontAutoPatchelf = true;`, which will give you access to the `auto-patchelf` script you can manually invoke.~~

~~Actually, it looks like it was even split off into its own package at some point, so you can just bring in just `auto-patchelf` without having to set `dontAutoPatchelf`!~~

Actually, actually, it looks like one actually _should_ bring in `autoPatchelfHook` with `dontAutoPatchelf` because `auto-patchelf` alone doesn't bring in the helper:

https://github.com/NixOS/nixpkgs/blob/b0d26fa2cdd3c8a5d298f94e3e0d19218b85c0c7/pkgs/build-support/setup-hooks/auto-patchelf.sh#L42-L84
