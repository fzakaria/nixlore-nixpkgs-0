From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: add missing dependencies
Date: Thu, 16 Oct 2025 06:50:39 +0000
Message-ID: <449426.rc2434768237@nixpkgs.nixlore.dev>
In-Reply-To: <449426.rc2434150345@nixpkgs.nixlore.dev>
References: <449426@nixpkgs.nixlore.dev> <449426.rc2434150345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449426#discussion_r2434768237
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

As far as I'm aware and according to the [manual](https://nixos.org/manual/nixpkgs/stable/#fun-substitute), `substitute` doesn't allow the use of regular expressions.

We could achieve the same result here by hard-coding the current upstream value for NotShowIn:
```
substituteInPlace nm-applet.desktop.in \
    --replace-fail "NotShowIn=KDE;GNOME;" "NotShowIn=KDE;GNOME;COSMIC;"
```

Would that be preferred in the long run?
