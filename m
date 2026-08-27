From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/garm: init
Date: Thu, 27 Aug 2026 13:05:19 +0000
Message-ID: <554709.rc3871962621@nixpkgs.nixlore.dev>
In-Reply-To: <554709.patch.47c01f1aea34@nixpkgs.nixlore.dev>
References: <554709@nixpkgs.nixlore.dev> <554709.patch.47c01f1aea34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554709#discussion_r3871962621
X-GitHub-Login: SuperSandro2000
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

Shouldn't this including the above writeToToml be abstracted in a module?
