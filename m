From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dnscache: run under systemd natively without mutable state
Date: Sat, 17 Oct 2026 14:40:38 +0000
Message-ID: <574229.rc4303070201@nixpkgs.nixlore.dev>
In-Reply-To: <574229.rc4290007324@nixpkgs.nixlore.dev>
References: <574229@nixpkgs.nixlore.dev> <574229.rc4290007324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574229#discussion_r4303070201
X-GitHub-Login: jerith666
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

Yeah, `dnscache` was probably architected before there was such a thing as systemd.  I'm never sure how much to defer to the original service's architecture vs. how much to align everything to systemd's view of the world.  :)

I want test this out on my server, but it might take me a few days to find the time for that.
