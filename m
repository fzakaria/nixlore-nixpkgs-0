From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-core-unwrapped: refactor, add strictDeps, structuredAttrs
Date: Thu, 04 Jun 2026 21:45:41 +0000
Message-ID: <528139.rc3359075517@nixpkgs.nixlore.dev>
In-Reply-To: <528139.patch.36e4bf6c0b3a@nixpkgs.nixlore.dev>
References: <528139@nixpkgs.nixlore.dev> <528139.patch.36e4bf6c0b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528139#discussion_r3359075517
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

Is there a reason `autoPatchelfHook`, or at least the `autopatchelf` script can't handle this?
