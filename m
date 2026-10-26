From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: 5.8.9 -> 6.1.4
Date: Mon, 26 Oct 2026 11:56:11 +0000
Message-ID: <566901.rc4376925539@nixpkgs.nixlore.dev>
In-Reply-To: <566901.patch.97d1692abbdf@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev> <566901.patch.97d1692abbdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901#discussion_r4376925539
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman/dns.nix b/nixos/tests/podman/dns.nix
> @@ -0,0 +1,65 @@
> [...]
> +    };
> +    dns_firewalld = {
> +      virtualisation.podman = {
> +        enable = true;
> +        defaultNetwork.settings.dns_enabled = true;
> +      };
> +
> +      networking.firewall.backend = "firewalld";

`networking.firewall.backend = "firewalld"` only selects the backend; it doesn't enable the service. As written, `dns_firewalld` evaluates with `services.firewalld.enable = false`, so this node runs without any firewall. `nixos/tests/firewall.nix` enables it like this:

```suggestion
      services.firewalld.enable = true;
      networking.nftables.enable = true;
```

I ran the test with this change: firewalld comes up and both subtests pass. That's expected, since netavark's nft driver adds the container subnets to firewalld's `trusted` zone.
