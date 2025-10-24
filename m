From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: warn about trustedInterfaces
Date: Fri, 24 Oct 2025 11:07:43 +0000
Message-ID: <454518.c3442553238@nixpkgs.nixlore.dev>
In-Reply-To: <454518@nixpkgs.nixlore.dev>
References: <454518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454518#issuecomment-3442553238
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see two options:

 1. The option [`--netfilter-mode=nodivert`](https://tailscale.com/kb/1241/tailscale-up) exists, which creates the `ts-*` iptables chains, but does not add them to `INPUT`, `FORWARD`, or `POSTROUTING`. (<https://github.com/tailscale/tailscale/blob/v1.90.1/wgengine/router/osrouter/router_linux.go#L593-L740>, <https://github.com/tailscale/tailscale/blob/v1.90.1/util/linuxfw/iptables_runner.go#L125-L212>)

    I might be done like this:

     1. create the extra empty chains `nixos-ts-*` in `networking.firewall.extraCommands` so they exist in the right positions in `nixos-fw`/...
     2. Wait for Tailscale to create `ts-*`
     3. Remove Tailscale's accept-all-rule: `iptables -t filter -D ts-input -i ${config.services.tailscale.interfaceName} -j ACCEPT`
     4. Add the `ts-*` chains to the firewall: `iptables -t ... -A nixos-ts-* -j ts-*`

    **BUT** we would need to detect when the `ts-*` chains are created, add them to `nixos-ts-*`, and ensure that Tailscale does not run `iptables -t filter -D ts-input -i ${config.services.tailscale.interfaceName} -j ACCEPT` again. *(Maybe could be done by copying the non-offending rules from `ts-*` to `nixos-ts-*` and never directly using `ts-*`, instead of jumping into `ts-*`.)*

 2. We could also patch Tailscale and revert <https://github.com/tailscale/tailscale/commit/ba6ec42f6d5558d04b683755aca63f88b1f2d5fc>

     ```nix
    (fetchpatch {
        url = "https://github.com/tailscale/tailscale/commit/ba6ec42f6d5558d04b683755aca63f88b1f2d5fc.diff";
        revert = true;
    })
    ```
 ---

 *Edit: An exit-node also configures NAT automatically and runs counter to NixOS firewall, but I think this is less of a problem, since it is only done if configured.*
