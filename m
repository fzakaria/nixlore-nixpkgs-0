From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: Small fixups
Date: Wed, 15 Oct 2025 23:19:40 +0000
Message-ID: <447693.rc2434196289@nixpkgs.nixlore.dev>
In-Reply-To: <447693.patch.31a736274bd9@nixpkgs.nixlore.dev>
References: <447693@nixpkgs.nixlore.dev> <447693.patch.31a736274bd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447693#discussion_r2434196289
X-GitHub-Login: SuperSandro2000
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

Files in the nix store are always world readable.
