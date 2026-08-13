From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Thu, 13 Aug 2026 10:16:15 +0000
Message-ID: <510342.rc3774423828@nixpkgs.nixlore.dev>
In-Reply-To: <510342.rc3697076972@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.rc3697076972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3774423828
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -141,6 +155,33 @@ in
> [...]
> +        after = [ "systemd-remount-fs.service" ];
> +        conflicts = [ "shutdown.target" ];
> +        unitConfig = {
> +          Description = "Import legacy update-users-groups.pl state for userborn";
> +          DefaultDependencies = false;
> +          ConditionPathExists = [
> +            "/var/lib/nixos/uid-map"
> +            "!/var/lib/userborn"

Yeah, I think it will become quite annoying to have to deal with cycles of migrating in both directions. We also don't remove the old perl state, so going back after a short experiment should work fine as long as the user didn't change their user config extensively while using userborn.
