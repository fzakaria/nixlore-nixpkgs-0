From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: fix pcsc-spy interpreter
Date: Sun, 27 Sep 2026 14:30:10 +0000
Message-ID: <560165.rc4115707732@nixpkgs.nixlore.dev>
In-Reply-To: <560165.rc4056933055@nixpkgs.nixlore.dev>
References: <560165@nixpkgs.nixlore.dev> <560165.rc4056933055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560165#discussion_r4115707732
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsclite/package.nix b/pkgs/by-name/pc/pcsclite/package.nix
> @@ -86,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall = ''
>      # pcsc-spy is a debugging utility and it drags python into the closure
>      moveToOutput bin/pcsc-spy "$dev"
> +    patchShebangs --host "$dev/bin/pcsc-spy"

[`patchShebangAuto`](https://github.com/NixOS/nixpkgs/blob/19d4f7dc485f74109bd66ef74231285ff797a823/pkgs/build-support/setup-hooks/patch-shebangs.sh#L107-L119) is not doing this automatically because it uses the build dependencies (`nativeBuildInputs`) for the `dev` output and this derivation has `strictDeps = true;`.

Given this is to be used in the host, I believe this is the appropriate fix.
