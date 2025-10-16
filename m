From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: add missing dependencies
Date: Thu, 16 Oct 2025 20:11:28 +0000
Message-ID: <449426.rc2437345102@nixpkgs.nixlore.dev>
In-Reply-To: <449426.rc2434150345@nixpkgs.nixlore.dev>
References: <449426@nixpkgs.nixlore.dev> <449426.rc2434150345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449426#discussion_r2437345102
X-GitHub-Login: Pandapip1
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

> I could be wrong, but wouldn't substituteInPlace fail more loudly if the substitution could not be performed in the future?

The `sed` would sill work if that line is modified, whereas the `substituteInPlace` would fail, which is the argument for `sed` instead of `substituteInPlace`. However, `sed` would silently fail if that line is removed, whereas `substituteInPlace` would throw an error, which is a point in favor of using `substituteInPlace`.
