From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: add support for DNS-SD configuration files
Date: Fri, 24 Oct 2025 21:54:44 +0000
Message-ID: <450842.rc2462101620@nixpkgs.nixlore.dev>
In-Reply-To: <450842.patch.b85b2a8ff206@nixpkgs.nixlore.dev>
References: <450842@nixpkgs.nixlore.dev> <450842.patch.b85b2a8ff206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450842#discussion_r2462101620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-resolved-dnssd.nix b/nixos/tests/systemd-resolved-dnssd.nix
> @@ -0,0 +1,37 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  nodes.querier = {
> +    services.resolved.enable = true;
> +    services.resolved.settings.Resolve.MulticastDNS = "true";
> +    services.resolved.openFirewallMdns = true;

```suggestion
    services.resolved = {
      enable = true;
      settings.Resolve.MulticastDNS = "true";
      openFirewallMdns = true;
    };
```
