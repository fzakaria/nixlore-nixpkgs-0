From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xray: pick settingsFile format by extension
Date: Wed, 25 Nov 2026 16:39:10 +0000
Message-ID: <586236.rc4697852821@nixpkgs.nixlore.dev>
In-Reply-To: <586236.patch.478bba0e97aa@nixpkgs.nixlore.dev>
References: <586236@nixpkgs.nixlore.dev> <586236.patch.478bba0e97aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586236#discussion_r4697852821
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

@pbsds Could you update this part to use the following? I don’t have write access to the PR.

```nix
findFirst (ext: hasSuffix ".${ext}" (toString cfg.settingsFile))
  (warn "Invalid file extension for Xray config file" "json")
  [
    "json"
    "yaml"
    "yml"
    "toml"
  ]
```
