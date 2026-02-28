From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sat, 28 Feb 2026 15:31:45 +0000
Message-ID: <478109.rc2867570799@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.7f6ea2a15f67@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.7f6ea2a15f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2867570799
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/containers.nix b/nixos/tests/nixos-test-driver/containers.nix
> @@ -0,0 +1,82 @@
> [...]
> +  containers = {
> +    c1 = {
> +      networking.firewall.enable = false;
> +      virtualisation.vlans = [ 1 ];
> +    };
> +    c2 = {
> +      networking.firewall.enable = false;
> +      virtualisation.vlans = [ 2 ];

So this test seems quite slow to me (note the monotonic time differences):

```
c1 # [14029.261278] c1 dhcpcd[228]: no valid interfaces found
c1 # [14029.261259] c1 dhcpcd[228]: no valid interfaces found
c12 # [14029.301390] c12 dhcpcd[213]: dhcpcd-10.2.4 starting
c12 # [14029.302137] c12 dhcpcd[241]: no valid interfaces found
c12 # [14029.302076] c12 dhcpcd[241]: no valid interfaces found
c2 # [14059.026840] c2 dhcpcd[226]: timed out
c2 # [14059.026759] c2 dhcpcd[226]: timed out
```

What's the reason for c2 still having DHCP? I wonder if we should turn this off by default for containers given the network is statically configured anyways.

Maybe re-check the performance gain to QEMU after doing this, the networking test becomes significantly faster by that :D 

EDIT: to be clear, this isn't c2-specific and disabling useDHCP for each container makes the test wayyy faster for me.
