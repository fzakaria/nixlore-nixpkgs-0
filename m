From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/homepage-dashboard: Allow multiple environmentFiles
Date: Sun, 18 Jan 2026 23:53:43 +0000
Message-ID: <471565.rc2702878399@nixpkgs.nixlore.dev>
In-Reply-To: <471565.rc2702101966@nixpkgs.nixlore.dev>
References: <471565@nixpkgs.nixlore.dev> <471565.rc2702101966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471565#discussion_r2702878399
X-GitHub-Login: non-bin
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

Thanks, I'll change that and add to the release notes then force push
