From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dnscache: run under systemd natively without mutable state
Date: Sat, 31 Oct 2026 04:50:32 +0000
Message-ID: <574229.rc4430583369@nixpkgs.nixlore.dev>
In-Reply-To: <574229.rc4290007324@nixpkgs.nixlore.dev>
References: <574229@nixpkgs.nixlore.dev> <574229.rc4290007324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574229#discussion_r4430583369
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
> @@ -105,21 +122,27 @@ in
> [...]
> +      };
> +      serviceConfig = {
> +        StandardInput = "file:/dev/urandom";
> +        # djbdns softlimit: -d DATALIMIT and -o250 open files.
> +        LimitDATA = 3000000;
> +        LimitNOFILE = 250;
> +        ExecStart = "${lib.getExe' pkgs.daemontools "envuidgid"} dnscache ${lib.getExe' cfg.package "dnscache"}";
> +      };

Any updates on this?
