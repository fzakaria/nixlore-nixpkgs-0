From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: use waydroid-nftables by default also if kernel.version >= 6.17
Date: Sun, 11 Jan 2026 05:52:43 +0000
Message-ID: <466473.c3734063263@nixpkgs.nixlore.dev>
In-Reply-To: <466473@nixpkgs.nixlore.dev>
References: <466473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466473#issuecomment-3734063263
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I've lost sufficient braincells with two people trying to explain my own PR to me 🤦

I appreciate your work and contributions (I would probably still be without a functioning waydroid package if not for you)

I didn't intend to say that you were wrong about how your own code works, but rather I was trying to understand why in my tests, it worked without what you said it needed (`networking.nftables.enable = true;`)

To clarify further, I was saying my theory on why this seemed to work is that the binary(s) from `pkgs.nftables` made avaliable to the waydroid networking script in your code was enough for waydroid to work despite the nftables nixos module not being enabled.

I don't have the experience to conclude that this is exactly what's going on here, but from what I read in the nftables module, (`nixos/modules/services/networking/nftables.nix`) most of what enabling it does is just adding `pkgs.nftables` to `systemPackages`, which is much like your code, which adds `pkgs.nftables` into the binary path of the waydroid networking script. In other words, it looks like the module is only required for controlling the firewall via the nftables systemd service, which waydroid doesn't seem need (at least for basic functionality). Hence why it works without the module.

I'm sorry for frusterating you by not explaining myself clearly enough.
