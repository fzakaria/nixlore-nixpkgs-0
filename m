From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: fix default gateway with privateNetwork
Date: Sun, 14 Jun 2026 08:15:49 +0000
Message-ID: <523016.c4701156814@nixpkgs.nixlore.dev>
In-Reply-To: <523016@nixpkgs.nixlore.dev>
References: <523016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523016#issuecomment-4701156814
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, the minimal example is this:
```
{
  containers.foo = {
    privateNetwork = true;
    hostAddress = "192.168.29.2";
    localAddress = "192.168.29.3";
    config = {
      systemd.network.enable = true;
    };
  };
}
```
> This is not possible, users need to be able to set the default gateway from the container configuration, which why this PR was done in the first place.

Well, this PR does not just enable users to set it. It *forces* users to set it, which is a breaking change and leads to duplicating the same thing (the hostAddress) twice. It also breaks the promise from the options manual:

> **containers.\<name\>.localAddress**
       The IPv4 address assigned to the interface in the container. If a hostBridge is used, this should be given with netmask to access the whole network. Otherwise the default netmask is /32 and routing is set up from localAddress to hostAddress and back.

Apparently that setup is no longer done. Or rather it is overwritten by making the interface managed "from within". So either "the within" needs to be complete and also setup the route back to the host as a default gateway, or not touch the interface at all.

I'm mostly in favor of that second approach. For container-like scenarios it is common to let the *host* setup interfaces and mounts and everything else and hand them over to the container, which then does not / should not touch it at all. That makes them ultimately portable, which I know is not that much of a concern when using `nix`, but that's the driving philosophy. I, for one still do like it that the same container config on multiple hosts with different networking settings still uses the exact same closure for the inside of the container, acting as proof that it's the exact same thing running.

Of course I don't mind that others try different setups, like managing the entire network setup from within a container, but this should not be forced upon users as a breaking change, but rather as an opt-in (perhaps inferred from their configs setting a default gateway).

> probably only because it's so old it predates most of the networking.interfaces

Nah, I'm pretty sure routes and addresses and gateways were there in the early NixOS days (still in a subversion repo without systemd), long before containers were introduced (which are based on `systemd-nspawn`).
