From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-setup [v2]
Date: Mon, 18 May 2026 07:33:11 +0000
Message-ID: <515773.rc3257095519@nixpkgs.nixlore.dev>
In-Reply-To: <515773.rc3242012879@nixpkgs.nixlore.dev>
References: <515773@nixpkgs.nixlore.dev> <515773.rc3242012879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515773#discussion_r3257095519
X-GitHub-Login: ElvishJerricco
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

I don't think the current state is revert-worthy. The issue is merely that there are `wantedBy` reverse dependencies that are A) redundant, and B) not a proper solution even without the udev rule. So, harmless, but also just should not be there.
