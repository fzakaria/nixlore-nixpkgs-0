From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordchatexporter-desktop: fix build for darwin + simpler
Date: Tue, 18 Aug 2026 13:29:59 +0000
Message-ID: <553777.rc3804497204@nixpkgs.nixlore.dev>
In-Reply-To: <553777.rc3801460044@nixpkgs.nixlore.dev>
References: <553777@nixpkgs.nixlore.dev> <553777.rc3801460044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553777#discussion_r3804497204
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discordchatexporter-desktop/package.nix b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
> @@ -23,13 +37,68 @@ buildDotnetModule (finalAttrs: {
> [...]
>  
> -  postFixup = ''
> -    ln -s $out/bin/DiscordChatExporter $out/bin/discordchatexporter
> +  executables = [ "DiscordChatExporter" ];
> +
> +  postPatch = ''
> +    substituteInPlace DiscordChatExporter.Gui/Services/SettingsService.cs \
> +      --replace-fail 'AppContext.BaseDirectory' 'Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "discordchatexporter")'

seems it moved on rebase. sorry for not checking. try one last time?
