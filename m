From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: use waydroid-nftables by default also if kernel.version >= 6.17
Date: Sat, 10 Jan 2026 23:50:48 +0000
Message-ID: <466473.c3733696268@nixpkgs.nixlore.dev>
In-Reply-To: <466473@nixpkgs.nixlore.dev>
References: <466473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466473#issuecomment-3733696268
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that package compatible with both iptables and nftables configs? I so I would just set nftables as the default and remove the iptables variant entirely.

From my understanding, as long as the backend is always `nftables` through `iptables-nft` and not `iptables-legacy`, both configurations should work just fine with `waydroid-nftables`.

Even so, that seems like an unnecessay breaking change. Why pull in the nftables variant if the old one worked perfectly fine with kernels < 6.17, ~and doing so would probably break waydroid if `networking.firewall.package = pkgs.iptables-legacy;`~

In `pkgs/by-name/wa/waydroid/package.nix`, we can see that `waydroid-nftables` will fail if `pkgs.nftables` doesn't work, which is the case if nftables is completely missing (ie replaced with `pkgs.iptables-legacy`).
```nix
wrapProgram $out/lib/waydroid/data/scripts/waydroid-net.sh \
  --prefix PATH ":" ${
    lib.makeBinPath [
      dnsmasq
      getent
      iproute2
      (if withNftables then nftables else iptables)
    ]
  }
```
Somehow though this is not the case. I've just tested with:
```nix
networking.firewall.package = pkgs.iptables-legacy;
virtualisation.waydroid.package = pkgs.waydroid-nftables;
```
and confirmed that the legacy version was being used with `iptables --version`:
```txt
iptables v1.8.11 (legacy)
```
Yet waydroid still works perfectly. So I suppose it is best to always use `waydroid-nftables`.

This is despite the `ip_tables` kernel module still being missing:
```
warning: the following units failed: firewall.service
× firewall.service - Firewall
     Loaded: loaded (/etc/systemd/system/firewall.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Sat 2026-01-10 15:46:50 PST; 498ms ago
 Invocation: 8886e3c08da34a4ab1e075b5a4e62ba1
    Process: 4162 ExecStart=firewall-start (code=exited, status=3)
   Main PID: 4162 (code=exited, status=3)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 4.6M
        CPU: 42ms

Jan 10 15:46:50 nixos systemd[1]: Starting Firewall...
Jan 10 15:46:50 nixos firewall-start[4242]: modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.18.3
Jan 10 15:46:50 nixos firewall-start[4240]: iptables v1.8.11 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
Jan 10 15:46:50 nixos firewall-start[4240]: Perhaps iptables or your kernel needs to be upgraded.
Jan 10 15:46:50 nixos systemd[1]: firewall.service: Main process exited, code=exited, status=3/NOTIMPLEMENTED
Jan 10 15:46:50 nixos systemd[1]: firewall.service: Failed with result 'exit-code'.
Jan 10 15:46:50 nixos systemd[1]: Failed to start Firewall.
```
And `pkgs.waydroid` is the one that fails, with the same error messages as seen in https://github.com/NixOS/nixpkgs/issues/459520.

In conclusion, it looks like it's true that the waydroid package should always be build with nftables. Should I make a new PR for this or force-push to this one and change its name?
