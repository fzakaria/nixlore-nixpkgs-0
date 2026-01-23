From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 23 Jan 2026 11:05:59 +0000
Message-ID: <478109.rc2720759260@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2720759260
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1421,3 +1409,174 @@ def switch_root(self) -> None:
> [...]
> +            addr_info.get("local")
> +            for iface in ip_output_data
> +            if iface.get("ifname") != "lo"
> +            for addr_info in iface.get("addr_info", [])
> +            if addr_info.get("family") == "inet"
> +        ]
> +
> +        return "\n".join(f"ssh -o User=root {addr}" for addr in ip_addresses)

The primary goal of using AF_VSOCK for QEMU was to not fiddle around in the guest's network stack. Otherwise you may end up testing a networking scenario PLUS changes in e.g. the firewall for this tools.

While looking at my private deployment that basically segregates services via systemd-nspawn I realized that there's `/run/systemd/nspawn/unix-export/auth/ssh` (`auth` being the machine name here) for each machine and I can SSH into it by `ssh -o "ProxyCommand socat - UNIX-CLIENT:/run/systemd/nspawn/unix-export/auth/ssh" foo`. Maybe we should leverage that?
