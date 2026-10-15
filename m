From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: 5.8.9 -> 6.1.4
Date: Thu, 15 Oct 2026 14:13:44 +0000
Message-ID: <566901.rc4284089091@nixpkgs.nixlore.dev>
In-Reply-To: <566901.rc4282695125@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev> <566901.rc4282695125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901#discussion_r4284089091
X-GitHub-Login: NyCodeGHG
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

hardcoding `podman+` / `podman*` is imo the wrong solution.
For the default network, it should work fine, but for other networks we would need netavark to mark its traffic in the firewall, so we can let it through.
