From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: use waydroid-nftables by default also if kernel.version >= 6.17
Date: Sun, 11 Jan 2026 00:45:58 +0000
Message-ID: <466473.c3733764582@nixpkgs.nixlore.dev>
In-Reply-To: <466473@nixpkgs.nixlore.dev>
References: <466473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466473#issuecomment-3733764582
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well that's my point, if nftables isn't available with `waydroid-nftables`, it causes networking issues... see the dozens of issues related to [`LXC_USE_NFT`](https://github.com/search?q=repo%3Awaydroid%2Fwaydroid+LXC_USE_NFT&type=issues) upstream. Which is why they switched the default back to iptables upstream.

I understand that this is a problem outside of nix, but from my understanding, regardless of which one of `pkgs.waydroid` and `pkgs.waydroid-nftables` is used, the corresponding package is guarenteed to be avaliable by nix:
```nix
# in pkgs/by-name/wa/waydroid/package.nix
wrapProgram $out/lib/waydroid/data/scripts/waydroid-net.sh \
  --prefix PATH ":" ${
    lib.makeBinPath [
      dnsmasq
      getent
      iproute2
      (if withNftables then nftables else iptables) # here!
    ]
  }
```
Which is why I haven't been able to find any issue with using `pkgs.waydroid-nftables` even if using legacy iptables for networking.
