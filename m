From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modemmanager: new systemd-networkd integration
Date: Tue, 12 May 2026 00:15:36 +0000
Message-ID: <516073.rc3222915303@nixpkgs.nixlore.dev>
In-Reply-To: <516073.patch.f56b5918665b@nixpkgs.nixlore.dev>
References: <516073@nixpkgs.nixlore.dev> <516073.patch.f56b5918665b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516073#discussion_r3222915303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/modemmanager.nix b/nixos/modules/services/networking/modemmanager.nix
> @@ -79,15 +85,26 @@ in
> [...]
> -          subject.isInGroup("networkmanager")
> -          && action.id.indexOf("org.freedesktop.ModemManager") == 0
> -          )
> -            { return polkit.Result.YES; }
> -      });
> -    '';
> +    security.polkit.extraConfig = lib.concatStrings [
> +      (lib.optionalString useNetworkManager ''

```suggestion
    security.polkit.extraConfig = lib.mkMerge [
    	(lib.mkIf useNetworkManager ''
```
