From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lidarr: harden systemd
Date: Sun, 30 Aug 2026 01:24:25 +0000
Message-ID: <545384.rc3888159921@nixpkgs.nixlore.dev>
In-Reply-To: <545384.patch.4bb5b93cba47@nixpkgs.nixlore.dev>
References: <545384@nixpkgs.nixlore.dev> <545384.patch.4bb5b93cba47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545384#discussion_r3888159921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/servarr/lidarr.nix b/nixos/modules/services/misc/servarr/lidarr.nix
> @@ -70,6 +113,74 @@ in
> [...]
> +        # Paths for TLS and DNS
> +        BindReadOnlyPaths = [
> +          builtins.storeDir
> +          "${config.security.pki.caBundle}:/etc/ssl/certs/ca-certificates.crt"
> +          "/etc"
> +          "-/etc/resolv.conf"
> +        ]
> +        ++ lib.optionals config.services.resolved.enable [

I am not sure if this would break if people are using knot-resolver daemon or unbound or so
