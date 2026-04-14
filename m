From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayle: init at 0.2.1
Date: Tue, 14 Apr 2026 17:40:22 +0000
Message-ID: <503416.rc3081342864@nixpkgs.nixlore.dev>
In-Reply-To: <503416.rc3081111103@nixpkgs.nixlore.dev>
References: <503416@nixpkgs.nixlore.dev> <503416.rc3081111103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503416#discussion_r3081342864
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  preInstall = ''
> +    mkdir -p "$out/share/icons/hicolor/scalable/apps"
> +    cp -r resources/icons "$out/share"
> +    cp resources/wayle-settings.svg "$out/share/icons/hicolor/scalable/apps"
> +  '';
> +  postInstall =
> +    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
> +      # bash

Still doesn't work for me. The syntax highlighting is provided by treesitter for me, so it is not related to LSP. I am not sure what VSCode does differently, but I've tried [this config](https://github.com/nix-community/nixd/blob/main/nixd/docs/editors/vscodium.nix), and it doesn't look much different compared to [your config](https://github.com/JohnRTitor/nix-conf/blob/hyprland/modules/home-manager/common/vscode.nix).

I am not sure what provides syntax highlighting in this particular case, as VSCode does not use treesitter. I would keep the comment, though
