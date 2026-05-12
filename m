From: "x7c2d" <x7c2d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modemmanager: new systemd-networkd integration
Date: Tue, 12 May 2026 10:45:31 +0000
Message-ID: <516073.rc3225729481@nixpkgs.nixlore.dev>
In-Reply-To: <516073.rc3222915303@nixpkgs.nixlore.dev>
References: <516073@nixpkgs.nixlore.dev> <516073.rc3222915303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516073#discussion_r3225729481
X-GitHub-Login: x7c2d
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

Thanks for looking at this! I've committed your suggestions.
