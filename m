From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Fri, 09 Jan 2026 09:26:27 +0000
Message-ID: <470248.rc2675456412@nixpkgs.nixlore.dev>
In-Reply-To: <470248.patch.1e3c78f75d1c@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.patch.1e3c78f75d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2675456412
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
> @@ -0,0 +1,250 @@
> [...]
> +                child_intf_count = len(list((bridge_path / "brif").iterdir()))
> +                if child_intf_count == 0:
> +                    logger.info("deleting bridge %s", bridge_name)
> +                    run_ip("link", "delete", bridge_name)
> +
> +
> +@contextlib.contextmanager
> +def mk_veth(

Just wondering. Isn't it nicer to rely on `systemd-nspawn` setting up the veths and bridge etc instead of doing this by hand?

```
     --network-interface=HOSTIF[:CONTAINERIF]
                            Assign an existing network interface to the
                            container
     --network-macvlan=HOSTIF[:CONTAINERIF]
                            Create a macvlan network interface based on an
                            existing network interface to the container
     --network-ipvlan=HOSTIF[:CONTAINERIF]
                            Create an ipvlan network interface based on an
                            existing network interface to the container
  -n --network-veth         Add a virtual Ethernet connection between host
                            and container
     --network-veth-extra=HOSTIF[:CONTAINERIF]
                            Add an additional virtual Ethernet link between
                            host and container
     --network-bridge=INTERFACE
                            Add a virtual Ethernet connection to the container
                            and attach it to an existing bridge on the host
     --network-zone=NAME    Similar, but attach the new interface to an
                            automatically managed bridge interface
     --network-namespace-path=PATH
```
