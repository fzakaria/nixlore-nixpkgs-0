From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: 5.8.9 -> 6.1.4
Date: Thu, 15 Oct 2026 12:02:04 +0000
Message-ID: <566901.rc4282695125@nixpkgs.nixlore.dev>
In-Reply-To: <566901.patch.e6dfba8a8c8e@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev> <566901.patch.e6dfba8a8c8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901#discussion_r4282695125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -201,6 +201,49 @@
> [...]
> +    ```nix
> +    {
> +      # iptables firewall needs "podman+", nftables needs "podman*"
> +      networking.firewall.interfaces."podman${if config.networking.nftables.enable then "*" else "+"}" = {
> +        allowedUDPPorts = [ 53 ];
> +        allowedTCPPorts = [ 53 ];
> +      };
> +    }

GOOD TO KNOW, hence that never worked!

We should add that to the default module as dns is something people expect to work OOB.
