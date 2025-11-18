From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: allow hard-coding container veth MAC address & add IPv6 SLAAC test case
Date: Tue, 18 Nov 2025 22:56:16 +0000
Message-ID: <462775.rc2539876850@nixpkgs.nixlore.dev>
In-Reply-To: <462775.rc2539864320@nixpkgs.nixlore.dev>
References: <462775@nixpkgs.nixlore.dev> <462775.rc2539864320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462775#discussion_r2539876850
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-ipv6-slaac.nix b/nixos/tests/containers-ipv6-slaac.nix
> @@ -0,0 +1,181 @@
> [...]
> +              IPv6PrivacyExtensions = true;
> +            };
> +          };
> +
> +          networking.firewall.allowedTCPPorts = [ 80 ];
> +
> +          services.httpd.enable = true;
> +          services.httpd.adminAddr = "foo@example.org";

I based this on another existing example, from which all these httpd settings stem. 

The `PrivacyExtensions`, I think, are a reasonable setting for the use case of assigning your container a stable address using SLAAC, where by specifying an explicit MAC you'd generally want to avoid the container self-assigning another random address.

The test will probably still work without that (just an addl. address being configured), but it becomes less useful as an example of how this could be reasonably deployed.
