From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/homepage-dashboard: Allow multiple environmentFiles
Date: Sun, 18 Jan 2026 05:07:12 +0000
Message-ID: <471565.rc2702101966@nixpkgs.nixlore.dev>
In-Reply-To: <471565.patch.d57c48cd2c62@nixpkgs.nixlore.dev>
References: <471565@nixpkgs.nixlore.dev> <471565.patch.d57c48cd2c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471565#discussion_r2702101966
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -304,4 +304,12 @@ in
> [...]
>      };
>    };
> +
> +  imports = [
> +    (lib.mkChangedOptionModule
> +      [ "services" "homepage-dashboard" "environmentFile" ]
> +      [ "services" "homepage-dashboard" "environmentFiles" ]
> +      (config: [ (lib.getAttrFromPath [ "services" "homepage-dashboard" "environmentFile" ] config) ])

```suggestion
      (config: [ config.services.homepage-dashboard.environmentFile ])
```
Nitpick, but there's no need to call the function here. `imports` are also usually at least above `config`.
