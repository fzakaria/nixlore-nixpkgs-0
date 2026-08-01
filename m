From: "nilathedragon" <nilathedragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxyman: add darwin support
Date: Sat, 01 Aug 2026 12:37:54 +0000
Message-ID: <547567.rc3695616892@nixpkgs.nixlore.dev>
In-Reply-To: <547567.rc3691907157@nixpkgs.nixlore.dev>
References: <547567@nixpkgs.nixlore.dev> <547567.rc3691907157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547567#discussion_r3695616892
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxyman/package.nix b/pkgs/by-name/pr/proxyman/package.nix
> @@ -1,63 +1,60 @@
> [...]
> -  src = appimageContents;
> -
> -  extraInstallCommands = ''
> -    install -Dm444 ${appimageContents}/proxyman.desktop -t $out/share/applications
> -    install -Dm444 ${appimageContents}/proxyman.png -t $out/share/icons/hicolor/256x256/apps
> -    substituteInPlace $out/share/applications/proxyman.desktop \
> -      --replace-fail "Exec=AppRun" "Exec=proxyman --"
> +  updateScript = writeShellScript "proxyman-update-script" ''

I see, so this is something we'd have to report to / fix in nixpkgs-update to get the most out of it. Looks good to me!
