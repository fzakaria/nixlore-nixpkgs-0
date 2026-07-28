From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Tue, 28 Jul 2026 16:35:47 +0000
Message-ID: <510342.rc3667445536@nixpkgs.nixlore.dev>
In-Reply-To: <510342.rc3653561149@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.rc3653561149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3667445536
X-GitHub-Login: r-vdp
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

ok, removed the sentinel, but this required some changes in #508608 which is now stacked on this PR, since they now run as one service with the userborn state dir as the sentinel. Running them as two services with the same sentinel is messy otherwise.
