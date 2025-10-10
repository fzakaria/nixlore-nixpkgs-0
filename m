From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: add missing dependencies
Date: Fri, 10 Oct 2025 18:17:26 +0000
Message-ID: <449426.rc2421567979@nixpkgs.nixlore.dev>
In-Reply-To: <449426.patch.fdf261415571@nixpkgs.nixlore.dev>
References: <449426@nixpkgs.nixlore.dev> <449426.patch.fdf261415571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449426#discussion_r2421567979
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -94,11 +94,21 @@ in
> [...]
>          ]
> +        # Hide nm-applet in COSMIC in favor of COSMIC's built-in network manager applet
> +        ++ [
> +          (networkmanagerapplet.overrideAttrs (oldAttrs: {
> +            postPatch = (oldAttrs.postPatch or "") + ''
> +              sed -i '/^NotShowIn=/ s/;*$/;COSMIC;/' nm-applet.desktop.in
> +            '';
> +          }))

`overrideAttrs` being used this way is now forbidden. Please see https://github.com/NixOS/nixpkgs/blob/fb45249f521ece9ed80bad5140361e5bbe36eb2d/pkgs/README.md?plain=1#L525. This patch should be applied directly to `networkmanagerapplet`.

(Note: I think an exception should be made if the `overrideAttrs`'d derivation in question is exposed as a package on its own, as it can make overriding variations a lot cleaner than build functions, but this is one of those cases where the use of `overrideAttrs` has the potential to cause issues)
