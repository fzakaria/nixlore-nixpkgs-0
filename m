From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Fri, 17 Apr 2026 00:17:53 +0000
Message-ID: <509346.rc3097158092@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3095390810@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3095390810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3097158092
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,404 @@
> [...]
> +      };
> +
> +      # Main WSGI service — starts after setup completes.
> +      systemd.services.linkding = {
> +        description = "linkding bookmark manager";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "linkding-setup.service" ];
> +        requires = [ "linkding-setup.service" ];

> I wonder if this is an interaction with `RemainsAfterExit` being set to true.

I don't think so. `RemainAfterExit` only makes the one-shot service appear as running after the process has exited.

> Why did you set that in the setup service, out of curiosity?

No super-coherent reason: it was reflex when using a one-shot service; I do like it so you can easily tell that a service started, as it would otherwise show up as "dead" even though it has run successfully. `RemainAfterExit` typically makes more sense for one-shot services that also have a shutdown so you can tell they are in some active state, e.g. firewall activation/deactivation.

In any case I don't think this has any bearing on whether or not the `linkding-setup.service` gets pulled in or not. The real takeaway here IMO is that without the explicit `Requires`, `linkding-setup.service` never got started.

I'll remove `RemainAfterExit` since it's not truly needed, however this doesn't change the question about `Requires`. I just ran the test again. Note that this time you can no longer rely on `systemctl is-active linkding-setup.service` to see if the unit got pulled in, since the unit will now always show up as dead even after a successful run. Instead, you have to look at the time of the last run. When you do this, it's clear that `linkding-setup.service` never got started when `linkding.service` was started.
