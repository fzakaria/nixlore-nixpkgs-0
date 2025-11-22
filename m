From: "p3lim" <p3lim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] knot-resolver{,-manager}_6: init at 6.0.16 and nixos/knot-resolver: init
Date: Sat, 22 Nov 2025 19:40:28 +0000
Message-ID: <463467.rc2553321476@nixpkgs.nixlore.dev>
In-Reply-To: <463467.patch.fd66108af069@nixpkgs.nixlore.dev>
References: <463467@nixpkgs.nixlore.dev> <463467.patch.fd66108af069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463467#discussion_r2553321476
X-GitHub-Login: p3lim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot-resolver.nix b/nixos/modules/services/networking/knot-resolver.nix
> @@ -0,0 +1,175 @@
> [...]
> +      reloadTriggers = [
> +        configFile
> +      ];
> +      serviceConfig = {
> +        Type = "notify";
> +        TimeOutStartSec = "600s";
> +        Environment = "KRES_LOGGING_TARGET=syslog";
> +        ExecStart = "${cfg.managerPackage}/bin/knot-resolver --config=/etc/knot-resolver/config.yaml";

Should this not be `${cfg.package}/bin/knot-resolver`?
