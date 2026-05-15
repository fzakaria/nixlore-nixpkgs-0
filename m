From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-setup [v2]
Date: Fri, 15 May 2026 06:21:33 +0000
Message-ID: <515773.rc3246286674@nixpkgs.nixlore.dev>
In-Reply-To: <515773.rc3242012879@nixpkgs.nixlore.dev>
References: <515773@nixpkgs.nixlore.dev> <515773.rc3242012879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515773#discussion_r3246286674
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -888,9 +888,18 @@ let
> [...]
> -      KERNEL=="tun", TAG+="systemd"
> -    '';
> +    services.udev.extraRules = lib.concatStringsSep "\n" (
> +      [ ''KERNEL=="tun", TAG+="systemd"'' ]
> +      # This creates a udev rule to start each service with a WantedBy
> +      # dependency on a device unit. It's needed because if the service
> +      # unit is loaded in stage 2 but its device was already up by
> +      # stage 1, systemd will not automatically start it.

I think it's fine to use device units like this. I couldn't find an explicit mention in the systemd docs, but there's also no reason to expect a device unit would be treated differently here.
There are [5 pages](https://github.com/search?q=%2FWantedBy%3D%28.%29%2B.device%2F&type=code&p=4) of results on github, so it's not very common, but people have been doing this for a while and it appears to work.

If I were to do the same with `upheldBy` instead of `wantedBy` it would work on NixOS as well. (I just didn't because I want to be able to stop these units manually.)
