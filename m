From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-core-unwrapped: refactor, add strictDeps, structuredAttrs
Date: Tue, 09 Jun 2026 13:57:26 +0000
Message-ID: <528139.rc3381193083@nixpkgs.nixlore.dev>
In-Reply-To: <528139.rc3359075517@nixpkgs.nixlore.dev>
References: <528139@nixpkgs.nixlore.dev> <528139.rc3359075517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528139#discussion_r3381193083
X-GitHub-Login: guylamar2006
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

We actually can't use autoPatchelfHook here because it aggressively scans and attempts to patch all ELF files. Since Arduino bundles pre-compiled microcontroller firmware and bootloaders (AVR, ARM, etc.) in its hardware directories, autoPatchelfHook will try to patch those embedded target files with the host's dynamic linker, which completely corrupts them. Because of this, we have to rely on dontPatchELF = true; and selectively run patchelf only on the host executables.
