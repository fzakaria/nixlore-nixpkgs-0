From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: allow hard-coding container veth MAC address & add IPv6 SLAAC test case
Date: Tue, 18 Nov 2025 22:49:53 +0000
Message-ID: <462775.rc2539864320@nixpkgs.nixlore.dev>
In-Reply-To: <462775.patch.dee54f2955af@nixpkgs.nixlore.dev>
References: <462775@nixpkgs.nixlore.dev> <462775.patch.dee54f2955af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462775#discussion_r2539864320
X-GitHub-Login: aleclearmind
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

Is this necessary for the purpose of the test? I'm also looking at things like `IPv6PrivacyExtensions`.
Can you shrink this file to the minimum?
