From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: 2.5.2 -> 2.5.10
Date: Mon, 28 Sep 2026 09:09:32 +0000
Message-ID: <567454.rc4120374683@nixpkgs.nixlore.dev>
In-Reply-To: <567454.patch.87d643251ab9@nixpkgs.nixlore.dev>
References: <567454@nixpkgs.nixlore.dev> <567454.patch.87d643251ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567454#discussion_r4120374683
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -83,10 +83,16 @@
> [...]
>          description = "Clash Verge Service Mode";
>          serviceConfig = {
> +          ExecStartPre = pkgs.writeShellScript "clash-verge-install-core" ''
> +            ${lib.getExe' pkgs.coreutils "install"} -d -m 0700 /var/lib/clash-verge-service/cores
> +            ${lib.getExe' pkgs.coreutils "install"} -m 0755 \
> +              ${cfg.package}/bin/verge-mihomo \
> +              /var/lib/clash-verge-service/cores/verge-mihomo
> +          '';

As a reviewer not familiar with this particular package or module, it's not at all clear to me why this would be useful or valuable rather than an unwanted change for at least some users.

Does upstream do something similar to this? If so, it'd be good to have a reference to the upstream unit. It'd be better still to just use the upstream unit with whatever patches or systemd overrides are needed to make it work.
