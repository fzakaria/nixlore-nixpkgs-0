From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xray: pick settingsFile format by extension
Date: Thu, 03 Dec 2026 05:05:12 +0000
Message-ID: <586236.rc4780157886@nixpkgs.nixlore.dev>
In-Reply-To: <586236.rc4697852821@nixpkgs.nixlore.dev>
References: <586236@nixpkgs.nixlore.dev> <586236.rc4697852821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586236#discussion_r4780157886
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203050512.IZLIfh66mpg9n6jxQnDI6UpNH8YkeFEg6Q0VNC_8tYU@z>

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -80,6 +85,16 @@ with lib;
> [...]
> +      settingsExtension =
> +        if cfg.settingsFile == null then
> +          "json"
> +        else
> +          findFirst (ext: hasSuffix ".${ext}" (toString cfg.settingsFile)) "json" [
> +            "yaml"
> +            "yml"
> +            "toml"

@nix-julia thanks!
