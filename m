From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: init at 5.2.2
Date: Sat, 02 May 2026 04:16:18 +0000
Message-ID: <510425.rc3176087849@nixpkgs.nixlore.dev>
In-Reply-To: <510425.patch.0d4d32f1481a@nixpkgs.nixlore.dev>
References: <510425@nixpkgs.nixlore.dev> <510425.patch.0d4d32f1481a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510425#discussion_r3176087849
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    desktopName = "Pandora Launcher";
> +    genericName = "Unofficial Minecraft Launcher";
> +    exec = "pandora_launcher";
> +    icon = "pandora_launcher";
> +  });
> +
> +  postInstall = ''
> +    install -Dm444 package/windows_icons/icon_256x256.png $out/share/icons/hicolor/256x256/apps/pandora_launcher.png

It's common practice to use imagemagick to generate the icon at different scales. Is there an SVG icon available? If not, we could still downscale the 256px icon.

Or if upstream already has multiple scales rendered, we could copy more/all of them. Or extract them from an ICO. Etc
