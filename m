From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-generic: init at 0.5.0
Date: Wed, 05 Aug 2026 11:02:19 +0000
Message-ID: <548873.rc3720016130@nixpkgs.nixlore.dev>
In-Reply-To: <548873.rc3706017128@nixpkgs.nixlore.dev>
References: <548873@nixpkgs.nixlore.dev> <548873.rc3706017128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548873#discussion_r3720016130
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  postInstall = ''
> +    install -Dm644 data/generic.portal -t $out/share/xdg-desktop-portal/portals
> +    install -Dm644 data/org.freedesktop.impl.portal.desktop.generic.service -t $out/share/dbus-1/services
> +    install -Dm644 data/xdg-desktop-portal-generic.service -t $out/share/systemd/user
> +
> +    mkdir -p $out/libexec
> +    mv $out/bin/xdg-desktop-portal-generic $out/libexec/
> +    rmdir $out/bin

Removed mainProgram, it shouldn't be nix runnable.
