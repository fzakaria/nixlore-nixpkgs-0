From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Sun, 02 Aug 2026 00:45:39 +0000
Message-ID: <510342.rc3697076972@nixpkgs.nixlore.dev>
In-Reply-To: <510342.patch.3d3e3dbfc497@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.patch.3d3e3dbfc497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3697076972
X-GitHub-Login: ElvishJerricco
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

This might be too niche for us to care about, but won't this be a problem for users who switched to userborn, then *back* to `users-groups.pl`, and are now switching *back again* to userborn?
