From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-setup [v2]
Date: Fri, 15 May 2026 00:10:13 +0000
Message-ID: <515773.rc3245014315@nixpkgs.nixlore.dev>
In-Reply-To: <515773.rc3242012879@nixpkgs.nixlore.dev>
References: <515773@nixpkgs.nixlore.dev> <515773.rc3242012879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515773#discussion_r3245014315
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

It's not really a workaround when it's just... doing the whole job on its own and must exist :P I think that the `wantedBy = [ deviceUnit ];` thing generally should not be expected to be a real solution to almost anything (again noting that `wantedBy` is generally fine, it's just `wantedBy` with a *device unit* on the right hand side that doesn't really make sense because of what device units conceptually are). So I'd say that the udev rule is an *actual* solution and the `wantedBy = [ deviceUnit ]` thing is simply wrong. There might be a better solution than the udev rule, but I am not aware of any such thing (well, except a proper network management daemon).
