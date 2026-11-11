From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xray: pick settingsFile format by extension
Date: Wed, 11 Nov 2026 08:56:19 +0000
Message-ID: <586236.rc4535860098@nixpkgs.nixlore.dev>
In-Reply-To: <586236.rc4529697323@nixpkgs.nixlore.dev>
References: <586236@nixpkgs.nixlore.dev> <586236.rc4529697323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586236#discussion_r4535860098
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -80,6 +85,16 @@ with lib;
> [...]
> +        if cfg.settingsFile == null then
> +          "json"
> +        else
> +          findFirst (ext: hasSuffix ".${ext}" (toString cfg.settingsFile)) "json" [
> +            "yaml"
> +            "yml"
> +            "toml"
> +          ];

Only `settings` go through `xray -test`, not `settingsFile` it seems. 

But sure, perhaps raise a warning if the suffix is not valid? This gives users time to migrate, allowing us to deprecate the fallback later if we chose to.
