From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 16 Oct 2026 12:07:36 +0000
Message-ID: <560431.rc4294477887@nixpkgs.nixlore.dev>
In-Reply-To: <560431.r5547547372@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev> <560431.r5547547372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r4294477887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/moonshine.nix b/nixos/tests/moonshine.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  testScript =
> +    { nodes, ... }:
> +    assert nodes.machine.networking.firewall.allowedTCPPorts == tcpPorts;
> +    assert nodes.machine.networking.firewall.allowedUDPPorts == udpPorts;
> +    assert nodes.machine.networking.firewall.interfaces.eth0.allowedTCPPorts == tcpPorts;
> +    assert nodes.machine.networking.firewall.interfaces.eth0.allowedUDPPorts == udpPorts;
> +    ''

```suggestion
    { nodes, ... }:
    ''
```
We can trust the module system to work
