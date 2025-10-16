From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: Small fixups
Date: Thu, 16 Oct 2025 08:43:43 +0000
Message-ID: <447693.rc2435080266@nixpkgs.nixlore.dev>
In-Reply-To: <447693.rc2434196289@nixpkgs.nixlore.dev>
References: <447693@nixpkgs.nixlore.dev> <447693.rc2434196289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447693#discussion_r2435080266
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
> @@ -150,16 +150,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
>    doInstallCheck = true;
>  
>    postInstall =
>      lib.optionalString stdenv.hostPlatform.isLinux ''
> -      install -D $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
> +      install -Dm644 $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules

Isn't `644` world readable?
I found that across nixpkgs, installing .rules file often uses `644`.
Keep in mind that I made the change because the build logs otherwise complain:
```
Executing udevCheckPhase
Configuration file /nix/store/chnasnix10gy1dp2al6cpr8la10ayax9-dolphin-emu-2509/etc/udev/rules.d/51-usb-device.rules is marked executable. Please remove executable permission bits. Proceeding anyway.
```
