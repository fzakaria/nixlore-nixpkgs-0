From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lidarr: harden systemd
Date: Sun, 30 Aug 2026 01:20:49 +0000
Message-ID: <545384.rc3888154107@nixpkgs.nixlore.dev>
In-Reply-To: <545384.patch.4bb5b93cba47@nixpkgs.nixlore.dev>
References: <545384@nixpkgs.nixlore.dev> <545384.patch.4bb5b93cba47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545384#discussion_r3888154107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/servarr/lidarr.nix b/nixos/modules/services/misc/servarr/lidarr.nix
> @@ -70,6 +113,74 @@ in
> [...]
> +        ++ lib.optionals config.services.resolved.enable [
> +          "/run/systemd/resolve/stub-resolv.conf"
> +          "/run/systemd/resolve/resolv.conf"
> +        ];
> +
> +        CapabilityBoundingSet = "";
> +        RestrictAddresFamilies = [
> +          "AF_UNIX"

we allow unix here, but socket binding is denied below. Does that not conflict?
