From: "ilovelinux" <ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: fix pcsc-spy interpreter
Date: Sun, 20 Sep 2026 12:26:53 +0000
Message-ID: <560165.rc4056933055@nixpkgs.nixlore.dev>
In-Reply-To: <560165.patch.82a791baa539@nixpkgs.nixlore.dev>
References: <560165@nixpkgs.nixlore.dev> <560165.patch.82a791baa539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560165#discussion_r4056933055
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsclite/package.nix b/pkgs/by-name/pc/pcsclite/package.nix
> @@ -86,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall = ''
>      # pcsc-spy is a debugging utility and it drags python into the closure
>      moveToOutput bin/pcsc-spy "$dev"
> +    patchShebangs --host "$dev/bin/pcsc-spy"

Shouldn't this be handled by the fixup phase automatically[^1][^2]?

[^1]: https://nixos.org/manual/nixpkgs/stable/#ssec-fixup-phase
[^2]: https://github.com/NixOS/nixpkgs/blob/2ee98fc13329d947df501117574039537c795c8c/pkgs/build-support/setup-hooks/patch-shebangs.sh
