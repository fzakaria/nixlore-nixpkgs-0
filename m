From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] betterdiscord-installer: 1.0.0-beta -> 1.3.0; adopted
Date: Sun, 22 Feb 2026 13:05:36 +0000
Message-ID: <471021.rc2837798526@nixpkgs.nixlore.dev>
In-Reply-To: <471021.patch.0784da9f2faa@nixpkgs.nixlore.dev>
References: <471021@nixpkgs.nixlore.dev> <471021.patch.0784da9f2faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471021#discussion_r2837798526
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/betterdiscord-installer/package.nix b/pkgs/by-name/be/betterdiscord-installer/package.nix
> @@ -18,17 +19,19 @@ appimageTools.wrapType2 {
>    inherit pname version src;
>  
>    extraInstallCommands = ''
> -    install -m 444 -D ${appimageContents}/betterdiscord.desktop -t $out/share/applications
> -    substituteInPlace $out/share/applications/betterdiscord.desktop \
> +    install -m 444 -D ${appimageContents}/betterdiscord-installer.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/betterdiscord-installer.desktop \
>        --replace 'Exec=AppRun' 'Exec=${pname}'

```suggestion
      --replace-fail 'Exec=AppRun' 'Exec=betterdiscord-installer'
```
