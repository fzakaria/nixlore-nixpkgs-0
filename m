From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Sun, 26 Jul 2026 22:18:16 +0000
Message-ID: <510342.rc3653561149@nixpkgs.nixlore.dev>
In-Reply-To: <510342.patch.3d3e3dbfc497@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.patch.3d3e3dbfc497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3653561149
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -135,6 +149,34 @@ in
> [...]
> +        after = [ "systemd-remount-fs.service" ];
> +        conflicts = [ "shutdown.target" ];
> +        unitConfig = {
> +          Description = "Import legacy update-users-groups.pl state for userborn";
> +          DefaultDependencies = false;
> +          ConditionPathExists = [
> +            "/var/lib/nixos/uid-map"
> +            "!/var/lib/userborn/.legacy-imported"

I don't think this sentinel is ideal because systems that are already running Userborn and don't want to import old users but still have the old files lying around would still run this and then have the sentil lying around forever. Maybe nicer would be to just use /var/lib/userborn itself which is always created as the StateDirecory when Userborn is started (irrespective of any config). If this directory exists, Userborn was already running in the past and we can assume that we don't want to import any legacy users.
