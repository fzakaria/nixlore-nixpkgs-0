From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freelens: init at 1.5.3
Date: Thu, 18 Sep 2025 21:20:52 +0000
Message-ID: <444099.rc2361224787@nixpkgs.nixlore.dev>
In-Reply-To: <444099.patch.781fdd547b6a@nixpkgs.nixlore.dev>
References: <444099@nixpkgs.nixlore.dev> <444099.patch.781fdd547b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444099#discussion_r2361224787
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freelens/package.nix b/pkgs/by-name/fr/freelens/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +    install -m 444 -D ${appimageContents}/${pname}.png $out/share/icons/hicolor/256x256/apps/${pname}.png
> +    substituteInPlace $out/share/applications/${pname}.desktop --replace-fail 'Exec=AppRun' 'Exec=${pname}'
> +    wrapProgram $out/bin/${pname} --set XDG_CURRENT_DESKTOP GNOME

Avoid injecting `pname` and instead hardcode the application name. The `pname` field isn't always representative of the application name
