From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-core-unwrapped: refactor, add strictDeps, structuredAttrs
Date: Thu, 04 Jun 2026 21:47:43 +0000
Message-ID: <528139.rc3359082862@nixpkgs.nixlore.dev>
In-Reply-To: <528139.patch.36e4bf6c0b3a@nixpkgs.nixlore.dev>
References: <528139@nixpkgs.nixlore.dev> <528139.patch.36e4bf6c0b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528139#discussion_r3359082862
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-core-unwrapped/package.nix b/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
> @@ -39,263 +39,265 @@
> [...]
> -        $out/share/arduino/hardware/tools/teensy{,_ports,_reboot,_restart,_serialmon}
> -    ''}
> -  '';
> +      ${lib.concatMapStringsSep "\n" (
> +        { jar, file }:
> +        ''
> +          jar xvf $out/${jar} ${file}
> +          patchelf --set-rpath ${finalAttrs.rpath} ${file}

Might be worth using the autopatchelf script here, should be able to drop the `rpath` attribute that way and have build-time dependency checking.
