From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordchatexporter-desktop: fix build for darwin + simpler
Date: Tue, 18 Aug 2026 06:08:07 +0000
Message-ID: <553777.rc3801460044@nixpkgs.nixlore.dev>
In-Reply-To: <553777.patch.692bec9edf33@nixpkgs.nixlore.dev>
References: <553777@nixpkgs.nixlore.dev> <553777.patch.692bec9edf33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553777#discussion_r3801460044
X-GitHub-Login: phanirithvij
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

This is the error I see when building on Linux.

```
       > substituteStream() in derivation discordchatexporter-desktop-2.47.3: ERROR: pattern AppContext.BaseDirectory doesn't match anything in fil
e 'DiscordChatExporter.Gui/Services/SettingsService.cs'

```
