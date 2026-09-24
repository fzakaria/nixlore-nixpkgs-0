From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/autoUpgrade: re-introduce reboot triggers
Date: Thu, 24 Sep 2026 17:48:57 +0000
Message-ID: <476361.rc4096702518@nixpkgs.nixlore.dev>
In-Reply-To: <476361.patch.f94a3a92bf52@nixpkgs.nixlore.dev>
References: <476361@nixpkgs.nixlore.dev> <476361.patch.f94a3a92bf52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476361#discussion_r4096702518
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -197,133 +214,242 @@ in
> [...]
> +                ''
> +              }
> +
> +              # Fall back to an empty set when a generation does not have the
> +              # reboot-triggers file.
> +              booted_triggers="/run/booted-system/reboot-triggers"
> +              if [ ! -f "$booted_triggers" ]; then
> +                booted_triggers="${emptyTriggers}"

Let's say I have an auto-updating system based off of nixpkgs:master. We merge your changes, my machine auto-updates - but it won't actually reboot, will it? I'll keep hitting this branch until I _manually_ restart the machine, so that `/run/booted-system/reboot-triggers` appears.

Perhaps missing `/run/booted-system/reboot-triggers` should force a reboot?
