From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: add missing dependencies
Date: Thu, 16 Oct 2025 09:22:02 +0000
Message-ID: <449426.rc2435195049@nixpkgs.nixlore.dev>
In-Reply-To: <449426.rc2434150345@nixpkgs.nixlore.dev>
References: <449426@nixpkgs.nixlore.dev> <449426.rc2434150345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449426#discussion_r2435195049
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanagerapplet/package.nix b/pkgs/by-name/ne/networkmanagerapplet/package.nix
> @@ -73,6 +73,9 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      chmod +x meson_post_install.py # patchShebangs requires executable file
>      patchShebangs meson_post_install.py
> +
> +    # Prevent applet from autostarting in COSMIC, which has its own built-in network applet
> +    sed -i '/^NotShowIn=/ s/;*$/;COSMIC;/' nm-applet.desktop.in

Seems like the last change to that specific part of the applet desktop file was [back in 2015](https://gitlab.gnome.org/GNOME/network-manager-applet/-/commit/2a7336451cb6f066dd7ea80bf9faed40881b0ebf), so I don't think there's much concern about having to update the hard-coded part in the future :slightly_smiling_face: 

Therefore changed to use `substituteInPlace`, as suggested
