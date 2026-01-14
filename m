From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpd-mpris: 0.4.1 -> 0.4.3
Date: Wed, 14 Jan 2026 18:34:14 +0000
Message-ID: <480061.rc2691590971@nixpkgs.nixlore.dev>
In-Reply-To: <480061.patch.6c658e8c35da@nixpkgs.nixlore.dev>
References: <480061@nixpkgs.nixlore.dev> <480061.patch.6c658e8c35da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480061#discussion_r2691590971
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpd-mpris/package.nix b/pkgs/by-name/mp/mpd-mpris/package.nix
> @@ -2,37 +2,31 @@
> [...]
> +    substituteInPlace mpd-mpris.desktop --replace-fail "Exec=" "Exec=$out/bin/"
> +  '';
> +
>    postInstall = ''
> -    install -Dm644 mpd-mpris.service $out/lib/systemd/user/mpd-mpris.service
> -    install -Dm644 mpd-mpris.desktop $out/etc/xdg/autostart/mpd-mpris.desktop
> +    install -Dm644 services/mpd-mpris.service -t $out/lib/systemd/user
> +    install -Dm644 mpd-mpris.desktop -t $out/etc/xdg/autostart

I'd prefer to leave this line as is.
