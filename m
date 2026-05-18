From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-setup [v2]
Date: Mon, 18 May 2026 09:12:23 +0000
Message-ID: <515773.rc3257678281@nixpkgs.nixlore.dev>
In-Reply-To: <515773.rc3242012879@nixpkgs.nixlore.dev>
References: <515773@nixpkgs.nixlore.dev> <515773.rc3242012879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515773#discussion_r3257678281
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

> So device units are not expected to pull in dependencies reliably in stage 2. It's not because dependencies behave differently for device units, it's because device units themselves behave differently in terms of unit activation.

I think that it's an implementation detail that someone writing a service shouldn't have to care about. The fact that `wantedBy = [ deviceUnit ]` is now broken is as much accidental as the fact that the udev rule method still works, only because the rule files are reloaded when entering stage 2. So, neither seems more "correct".

> A Wants= dependency merely propagates start jobs, it doesn't actually say that the active state of this unit influences the unit being wanted. So the semantics provided by wantedBy = [ "dev-foo.device" ]; fundamentally do not implement the desired behavior here. It's wrong.

All right, I think you have convinced me here. 

I'll make a PR to remove all uses of `wantedBy = [ "*.device" ]` here and in other modules which broke after the switch to systemd initrd.

>  IMHO, this is not critical enough to be included in 26.05, 

It is, in my opinion: this PR fixes three rather nasty bugs with the default networking backend, including the one that complitely kills the network if you disable resolvconf. The problem that ElvishJerricco brought up is valid but it's indeed harmless.
