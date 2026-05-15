From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-setup [v2]
Date: Fri, 15 May 2026 19:12:26 +0000
Message-ID: <515773.rc3250441574@nixpkgs.nixlore.dev>
In-Reply-To: <515773.rc3242012879@nixpkgs.nixlore.dev>
References: <515773@nixpkgs.nixlore.dev> <515773.rc3242012879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515773#discussion_r3250441574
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

> there's also no reason to expect a device unit would be treated differently here

They're not. When a device unit has dependencies, those are pulled in like with any other unit type. That's normal and does not behave differently. What's different is how they activate and when.

A `Wants=` dependency (which is what's created by the `wantedBy` NixOS option) simply means that when this unit has a start job queued, all its `Wants=` dependencies should also have a start job queued at the same time. This is consistent between device units and other unit types. What's different is that a device unit will have a start job queued when the corresponding device appears. This is unlike other unit types, most of which only get queued when explicitly started or when depended on by another unit being queued. Of course, if a device unit's start job was queued by the device appearing, then that start job will complete immediately; but the point is that the semantics of a start job happened all the same as with any other unit type: the unit is active when the start job is done and its `Wants=` dependencies also had start jobs queued.

And *when* they activate matters a lot, as we saw last time around. Device units are likely to activate in stage 1, and they are unlikely to deactivate in the transition from stage 1 to stage 2. *That* part is what's unusual about device units. What's *not* unusual is the consequences of that. For *any* unit that activates in stage 1 and remains active through the transition, it won't get a new start job in stage 2, and thus `Wants=` dependencies of that unit that are newly found in stage 2 won't have a start job propagated from it. It's just that it's very unusual for a unit in stage 2 to have been started in stage 1.... *unless it's a device unit*. When it's a device unit it's pretty normal.

So device units are not expected to pull in dependencies reliably in stage 2. It's not because dependencies behave differently for device units, it's because device units themselves behave differently in terms of unit activation.

> I think it's fine to use device units like this.

It's clearly not. A `Wants=` dependency *merely propagates start jobs*, it doesn't actually say that the active state of this unit influences the unit being wanted. So the semantics provided by `wantedBy = [ "dev-foo.device" ];` *fundamentally do not implement the desired behavior here*. It's wrong. The desired behavior is that our service has a start job queued *once* if the device exists, which is not something that can be directly expressed with systemd semantics. `upheldBy = [ deviceUnit ];` is *close*, but it's not right because as you said the service should only get the one normal start job and should not be restarted just because the device unit is still active.

The udev rule implements the actual desired behavior: we get one start job if the device exists, rather than specifically when the device unit has its own start job.
