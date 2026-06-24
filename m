From: "VarNepvius" <VarNepvius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oxygenfonts: Include missing Oxygen Sans font files and migrate to installFonts
Date: Wed, 24 Jun 2026 09:22:15 +0000
Message-ID: <512963.rc3465969599@nixpkgs.nixlore.dev>
In-Reply-To: <512963.rc3465930156@nixpkgs.nixlore.dev>
References: <512963@nixpkgs.nixlore.dev> <512963.rc3465930156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512963#discussion_r3465969599
X-GitHub-Login: VarNepvius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxygenfonts/package.nix b/pkgs/by-name/ox/oxygenfonts/package.nix
> @@ -19,7 +19,7 @@ stdenvNoCC.mkDerivation {
>      runHook preInstall
>  
>      mkdir -p $out/share/fonts/truetype
> -    cp */Oxygen-Sans.ttf */Oxygen-Sans-Bold.ttf */OxygenMono-Regular.ttf $out/share/fonts/truetype
> +    cp OxygenSans-version-0.4/*/Oxygen-Sans*.ttf */OxygenMono-Regular.ttf $out/share/fonts/truetype

No, this would either produce unexpected results or break the build entirely. The `version-0.4` and `version-0.2` directories contain TTF files of the same name (`Oxygen-Sans.ttf` and `Oxygen-Sans-Bold.ttf`) but different version. So they would conflict.

So we only want the files from the `OxygenSans-version-0.4` directory, not `OxygenSans-version-0.2`.
