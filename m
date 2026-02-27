From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: Add iplvan support
Date: Fri, 27 Feb 2026 08:05:17 +0000
Message-ID: <493244.c3971427735@nixpkgs.nixlore.dev>
In-Reply-To: <493244@nixpkgs.nixlore.dev>
References: <493244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493244#issuecomment-3971427735
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the kernel [docs](https://docs.kernel.org/networking/ipvlan.html) I came up with this:
```nix
ipvlan = {
  name = "IPVLAN";
  nodes.client = {
    virtualisation.interfaces.enp1s0.vlan = 1;
    networking = {
      useNetworkd = networkd;
      useDHCP = false;
      ipvlans = {
        ipvlan1.interface = "enp1s0";
        ipvlan2.interface = "enp1s0";
      };
    };
  };
  testScript = ''
    with subtest("Wait for networking to come up"):
        client.wait_for_unit("network.target")
                                                                                   
    with subtest("Can move IPVLANs to separate network namespaces"):
        client.succeed("ip netns add ns1 && ip link set dev ipvlan1 netns ns1")
        client.succeed("ip netns add ns2 && ip link set dev ipvlan2 netns ns2")
                                                                                   
    with subtest("Can configure the IPVLAN interfaces"):
        client.succeed("ip netns exec ns1 ip addr add 192.168.1.1/24 dev ipvlan1")
        client.succeed("ip netns exec ns2 ip addr add 192.168.1.2/24 dev ipvlan2")
        client.succeed("ip netns exec ns1 ip link set dev ipvlan1 up")
        client.succeed("ip netns exec ns2 ip link set dev ipvlan2 up")
                                                                                   
    with subtest("IPVLAN interfaces can ping each other"):
        client.succeed("ip netns exec ns1 ping -c 1 192.168.1.2")
        client.succeed("ip netns exec ns2 ping -c 1 192.168.1.1")
  '';
};
```

It seems to work.
