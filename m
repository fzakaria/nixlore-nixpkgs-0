From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altair: add darwin support
Date: Wed, 04 Feb 2026 23:33:42 +0000
Message-ID: <436155.rc2766411708@nixpkgs.nixlore.dev>
In-Reply-To: <436155.patch.2381bb7f8b79@nixpkgs.nixlore.dev>
References: <436155@nixpkgs.nixlore.dev> <436155.patch.2381bb7f8b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436155#discussion_r2766411708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
> @@ -1,42 +1,94 @@
> [...]
> +
> +    extraInstallCommands = ''
> +      wrapProgram $out/bin/${pname} \
> +          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
> +
> +      install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +      substituteInPlace $out/share/applications/${pname}.desktop \
> +        --replace 'Exec=AppRun' 'Exec=${pname}'

Using pname like this is an anti pattern which should be avoided.
