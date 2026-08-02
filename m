From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Sun, 02 Aug 2026 13:50:12 +0000
Message-ID: <510342.rc3699236830@nixpkgs.nixlore.dev>
In-Reply-To: <510342.rc3697076972@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.rc3697076972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3699236830
X-GitHub-Login: nikstur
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

I'd say we shouldn't worry about this. In the largest majority of cases, switching to Userborn even without importing the legacy state already works perfectly fine. So this would be a fix for the niche of the niche of the niche.
