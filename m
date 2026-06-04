From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-core-unwrapped: refactor, add strictDeps, structuredAttrs
Date: Thu, 04 Jun 2026 21:58:38 +0000
Message-ID: <528139.rc3359125306@nixpkgs.nixlore.dev>
In-Reply-To: <528139.patch.36e4bf6c0b3a@nixpkgs.nixlore.dev>
References: <528139@nixpkgs.nixlore.dev> <528139.patch.36e4bf6c0b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528139#discussion_r3359125306
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-core-unwrapped/package.nix b/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
> @@ -39,263 +39,265 @@
> [...]
> +        file = "libs/linux/libjSSC-2.8_x86_64.so";
> +      }
> +      ++ lib.optional (stdenv.hostPlatform.system == "i686-linux") {
> +        jar = "share/arduino/lib/jssc-2.8.0-arduino4.jar";
> +        file = "libs/linux/libjSSC-2.8_x86.so";
> +      };
> +    # abiVersion 6 is default, but we need 5 for `avrdude_bin` executable
> +    ncurses5 = ncurses.override { abiVersion = "5"; };

This must be exposed in `all-packages.nix`. I can't find the link to the docs, but I'm ~99% sure you're no longer allowed to do `.override` or `.overrideAttrs` inside a derivation for another package. IIRC this is to keep better track of intentionally outdated libraries and to prevent duplication.
