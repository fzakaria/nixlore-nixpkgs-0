From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qusb2snes: init at 0.7.35
Date: Sun, 09 Nov 2025 12:05:02 +0000
Message-ID: <459992.rc2507946822@nixpkgs.nixlore.dev>
In-Reply-To: <459992.patch.f640ab99a9d1@nixpkgs.nixlore.dev>
References: <459992@nixpkgs.nixlore.dev> <459992.patch.f640ab99a9d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459992#discussion_r2507946822
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qusb2snes/package.nix b/pkgs/by-name/qu/qusb2snes/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Websocket server that provides a unified protocol for accessing SNES (or SNES emulators) software";
> +    license = lib.licenses.gpl3Plus;
> +    homepage = "https://skarsnik.github.io/QUsb2snes/";
> +    maintainers = with lib.maintainers; [ alexland7219 ];

Other important `meta` fields that should be here:
- `platforms`: without it Hydra won't build and cache the program (and it's a hefty program)
  - plain mkDerivation doesn't predefine any `meta.platforms`, so you have to define yours
- `mainProgram`:
  - for flake commands: `nix run nixpkgs#PACKAGE` will know exactly what executable to run
  - for `lib.getExe`: it relies on this attr and warns you, if it's not set
  - since there's only one executable in `$out/bin`, it must be set as `mainProgram`

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
