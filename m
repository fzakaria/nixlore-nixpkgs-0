From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode: 1.14.48 -> 1.15.3
Date: Sat, 16 May 2026 06:57:52 +0000
Message-ID: <520459.rc3252399828@nixpkgs.nixlore.dev>
In-Reply-To: <520459.patch.d00e95bd5b5c@nixpkgs.nixlore.dev>
References: <520459@nixpkgs.nixlore.dev> <520459.patch.d00e95bd5b5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520459#discussion_r3252399828
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -98,7 +116,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        --config=electron-builder.config.ts \
>        --config.electronDist="$HOME/.electron-dist" \
>        --config.electronVersion=${electron.version} \
> -      --config.asarUnpack='**/*.node'
> +      --config.asarUnpack='**/*.node' \
> +      ${lib.optionalString stdenvNoCC.hostPlatform.isDarwin "--config.mac.identity=null"}

You can just add `--config.mac.identity=null` without `lib.optionalString stdenvNoCC.hostPlatform.isDarwin`.
