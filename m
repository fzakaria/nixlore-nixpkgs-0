From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/garm: init
Date: Fri, 28 Aug 2026 07:14:10 +0000
Message-ID: <554709.rc3878642213@nixpkgs.nixlore.dev>
In-Reply-To: <554709.rc3871962621@nixpkgs.nixlore.dev>
References: <554709@nixpkgs.nixlore.dev> <554709.rc3871962621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554709#discussion_r3878642213
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/garm.md b/nixos/modules/services/continuous-integration/garm.md
> @@ -0,0 +1,129 @@
> [...]
> +```
> +
> +The service runs as a dynamic user in a restricted environment, so it needs to
> +be granted access to whatever the provider talks to. For Incus:
> +
> +```nix
> +{
> +  systemd.services.garm.serviceConfig.SupplementaryGroups = [ "incus-admin" ];

I thought about it, but came to the conclusion it would be overkill for now. It wouldn't safe much, and we are only packaging one out of ~10 upstream providers right now. Also, the same provider can be added multiple times to the list, you might want to run incus containers and incus vms in the same config. So I'd like to keep this for a follow-up, ideally after another provider was added.
