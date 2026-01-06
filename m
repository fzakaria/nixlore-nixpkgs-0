From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crowdsec-firewall-bouncer: use cscli from the nix store instead of /run/current-system/sw/bin
Date: Tue, 06 Jan 2026 20:58:45 +0000
Message-ID: <476312.c3716324985@nixpkgs.nixlore.dev>
In-Reply-To: <476312@nixpkgs.nixlore.dev>
References: <476312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476312#issuecomment-3716324985
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I can also confirm that it does the trick. I've updated this PR accordingly.

As a side note, I also had this error:

`janv. 06 02:07:00 aero-server cs-firewall-bouncer[443343]: time="2026-01-06T02:07:00+01:00" level=error msg="error while inserting set entry in iptables : exit status 1 --> ip6tables v1.8.11 (nf_tables): Can't open socket to ipset.\n\n"`

I use ip tables (can't use nftables because I use podman) and apparmor (no profiles, it's just protecting dbus-broker). I can't think of anything else in my setup that could interfere.

Adding this snippet (claude.ai generated) to my config solves the problem.

Am I the only one to have this error ? Can the workaround be improved ? Should it be up-streamed into nixpkgs ?

```nix
    systemd.services.crowdsec-firewall-bouncer = {
      serviceConfig = {
        # Remove the syscall filter that's blocking netlink
        SystemCallFilter = lib.mkForce [ ];

        # Keep other security restrictions but relax the critical ones
        RestrictAddressFamilies = lib.mkForce [
          "AF_NETLINK"
          "AF_UNIX"
          "AF_INET"
          "AF_INET6"
        ];

        # Allow the child processes (iptables/ipset) to inherit capabilities
        AmbientCapabilities = lib.mkForce [
          "CAP_NET_ADMIN"
          "CAP_NET_RAW"
        ];
        CapabilityBoundingSet = lib.mkForce [
          "CAP_NET_ADMIN"
          "CAP_NET_RAW"
        ];
      };
    };
```
